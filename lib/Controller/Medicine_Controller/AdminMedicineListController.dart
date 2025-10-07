import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../Model/Medicine_model/adminMedicineListModel.dart';
import '../../Service/Api_Service.dart';

class AdminMedicineController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoaded = false.obs;
  RxBool isError = false.obs;
  Rx<AdminmedicineModel?> AdminMedicineData = Rx(null);

  RxList<Data?> AdminMedicineList = RxList();

  Future<void> adminMedicineDataz(String token,int userid) async {
    print("-----benebebn");

    isLoading.value = true;
    isLoaded.value = false;
    try {
      Map<String, dynamic> resp = await ApiServices.AdminMedicineList(token: token, userId: userid);
      print("-----onsultDoctorList-----$resp");
      if (resp['status'] == 'ok') {
        print("-----cccccconsultDoctorList1-----");
        AdminMedicineData.value = AdminmedicineModel.fromJson(resp);
        AdminMedicineList.value = AdminMedicineData.value?.data ?? [];
        isLoading.value = true;
      } else {
        print("-----cccccconsultDocto0rList2-----");
        AdminMedicineList.clear();
        isError.value = true;
      }
    } catch (e) {
      isLoaded.value = false;
      print("-----cccccconsultDoctorList3-----");

      ///popup
    } finally {
      isLoading.value = false;
    }
    print("-----cccccconsultDoctorList4-----");

  }

}
