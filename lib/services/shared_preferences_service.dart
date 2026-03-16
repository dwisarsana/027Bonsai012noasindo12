import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/bonsai_project_model.dart';

class SharedPreferencesService {
  static const String _projectsKey = 'bonsai_projects';
  static const String _lastProjectKey = 'bonsai_last_project';
  static const String _appearanceModeKey = 'appearance_mode';
  static const String _animationModeKey = 'animation_mode';

  Future<void> saveProject(BonsaiProject project) async {
    final prefs = await SharedPreferences.getInstance();

    // Save to list
    List<String> projectStrings = prefs.getStringList(_projectsKey) ?? [];
    projectStrings.add(project.toJson());
    await prefs.setStringList(_projectsKey, projectStrings);

    // Save as last project
    await prefs.setString(_lastProjectKey, project.toJson());
  }

  Future<List<BonsaiProject>> getProjects() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> projectStrings = prefs.getStringList(_projectsKey) ?? [];
    return projectStrings.map((str) => BonsaiProject.fromJson(str)).toList().reversed.toList();
  }

  Future<void> deleteProject(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> projectStrings = prefs.getStringList(_projectsKey) ?? [];

    projectStrings.removeWhere((str) {
      final proj = BonsaiProject.fromJson(str);
      return proj.id == id;
    });

    await prefs.setStringList(_projectsKey, projectStrings);

    final lastProjectStr = prefs.getString(_lastProjectKey);
    if (lastProjectStr != null) {
      final lastProj = BonsaiProject.fromJson(lastProjectStr);
      if (lastProj.id == id) {
        if (projectStrings.isNotEmpty) {
           await prefs.setString(_lastProjectKey, projectStrings.last);
        } else {
           await prefs.remove(_lastProjectKey);
        }
      }
    }
  }

  Future<BonsaiProject?> getLastProject() async {
    final prefs = await SharedPreferences.getInstance();
    String? projectStr = prefs.getString(_lastProjectKey);
    if (projectStr != null) {
      return BonsaiProject.fromJson(projectStr);
    }
    return null;
  }

  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Settings
  Future<String> getAppearanceMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_appearanceModeKey) ?? 'Zen Garden';
  }

  Future<void> setAppearanceMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_appearanceModeKey, mode);
  }

  Future<String> getAnimationMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_animationModeKey) ?? 'Balanced';
  }

  Future<void> setAnimationMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_animationModeKey, mode);
  }
}
