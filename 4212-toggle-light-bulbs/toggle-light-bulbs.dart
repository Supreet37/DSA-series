class Solution {
  List<int> toggleLightBulbs(List<int> bulbs) {
     Map<int, bool> mapOfLights = {};

  for (int i = 0; i < bulbs.length; i++) {
    if (mapOfLights.containsKey(bulbs[i])) {
      if (mapOfLights[bulbs[i]] == true) {
        mapOfLights[bulbs[i]] = false;
      } else {
        mapOfLights[bulbs[i]] = true;
      }
    } else {
      mapOfLights[bulbs[i]] = true;
    }
  }
  print(mapOfLights);

  List<int> result = [];

  for (var currentLight in mapOfLights.entries) {
    if (currentLight.value == true) {
      result.add(currentLight.key);
    }
  }
  result.sort();
  return (result); 
  }
}