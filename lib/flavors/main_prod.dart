import 'package:el_moasser_app/flavors/flavor_config.dart';
import 'package:el_moasser_app/shared_main.dart';

void main(){
  sharedMain(flavor: Flavor.prod,baseUrl: "https://api.elmoasser.gps.com.eg/",);
}