import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_fluttah/model/team_model.dart';

class TeamController extends GetxController {
  var isLoading = false.obs;

  var teamModel = Rxn<PremierLeagueModel>();

  final RxList<Team> listTeam = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  // Fetch API
  Future<void> fetchTeams() async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        teamModel.value = premierLeagueModelFromJson(response.body);

        listTeam.assignAll(teamModel.value!.teams);
      } else {
        Get.snackbar("Gagal", "Failed to connect to API!");
      }
    } catch (e) {
      Get.snackbar("Gagal", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // Refresh API
  Future<void> refreshTeams() async {
    await fetchTeams();
  }
}