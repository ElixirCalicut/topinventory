// ignore_for_file: use_build_context_synchronously
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:topinv/views/core/db/storedprocedure.dart';
import 'package:topinv/views/dashboard/additems.dart';
import 'package:topinv/views/dashboard/addmaster.dart';
import 'package:topinv/views/dashboard/addsupplier.dart';
import 'package:topinv/views/dashboard/branch.dart';
import 'package:topinv/views/dashboard/customer.dart';
import 'package:topinv/views/dashboard/expenses.dart';
import 'package:topinv/views/dashboard/sungroup.dart';
import 'package:topinv/views/dashboard/taxes.dart';

import '../dashboard/adddgroup.dart';

final GlobalKey<_DetailsScreenState> _myWidgetKey =
    GlobalKey<_DetailsScreenState>();

class DetailsScreen extends StatefulWidget {
  final String action;
  const DetailsScreen({Key? key, required this.action}) : super(key: key);

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<List<Map<String, dynamic>>> dataNotifier =
      ValueNotifier<List<Map<String, dynamic>>>([]);
  final actionMessages = {
    'Item Departments': 'This will delete the department',
    'Item Groups': 'This will delete the Group',
    'Payment Modes': 'This will delete the payment mode',
    'Items': 'This will delete the Item',
    'Delivery Area': 'This will delete the delivery area',
    'Raw Material Group': 'This will delete the Raw material group',
    'Raw Material': 'This will delete the Raw material',
    'Tables': 'This will delete the table',
    'Table Locations': 'This will delete the table location',
    'Users': 'This will delete the user',
    'Online provider': 'This will delete the online provider',
    'Discount Voucher': 'This will delete the discount voucher'
  };
  bool saveItem = false;
  bool isDiscountActive = false;
  bool isDiscountDateActive = false;
  int _click = 0;
  String storedUsername = '';
  String title1 = '';

  late int groupId1;
  // Map<String, Map<int, TextEditingController>> controllersMap = {};
  TextEditingController _searchController = TextEditingController();
  Map<String, Map<int, TextEditingController>> controllersMap = {};
  final ValueNotifier<bool> _isDropdownOpenNotifier =
      ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isDropdownOpenNotifier1 =
      ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isDropdownOpenCategoryNotifier =
      ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isDropdownOpenDiscountTypeNotifier =
      ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isDropdownOpenDepartmentNotifier =
      ValueNotifier<bool>(false);

  bool _isDropdownOpen = false;
  int _selectedIndex = 0;
  late TabController _tabController;
  late String title;
  late int currencyDecimal = 2;
  late String message;
  late String oldRawMaterialName = '';
  File? selectedImage;
  var rawMaterialGroupId;
  var itemWiseExtraOptionID;
  var unitId;
  late String selectedOption = 'Item Name';
  List<String> printers = [
    'POS Printer',
    'Kitchen Printer',
    'Juice Printer',
    'Extra Printer1',
    'Extra Printer2',
    'Extra Printer3',
    'Extra Printer4',
    'Extra Printer5'
  ];
  List<bool> _checkboxValues = List<bool>.generate(8, (index) => false);

  late String itemType = 'Normal';
  List<String> kduNames = [];
  Color selectedColor = Colors.transparent;
  Color selectedBackColor = Colors.white;
  Color selectedTextColor = Colors.black;
  List<String> options = ['Item Name', 'Group Name'];
  late List<String> columns = [];
  int _currentIndex = 0;
  late List<String> usersList = [];
  var groupId;
  var rawMaterialGroupID;
  bool isActive = true;
  var oldCardName;
  String oldLocationName = '';
  late List<String> columns1 = ['Name', 'Rate', 'Spcl. Rate'];
  late List<String> columns2 = ['Extra Options'];
  late List<Map<String, dynamic>> data = [];
  late List<Map<String, dynamic>> data2 = [];
  var designationId;
  var oldGroupName;
  var department;
  var departmentId;
  var group;
  var oldUserCode;
  late bool isAdmin = false;
  int adminValue = 0;
  Set<int> _removeRows2 = {};
  Set<int> _selectedRows = {};
  Set<int> _selectedRows1 = {};
  Set<int> _selectedRows2 = {};
  String _selectedItem = '';
  String _selectedCategory = 'Discount';
  late String _selectedDepartment = '';
  String _selectedDiscountType = 'All';
  String _selectedItem1 = '';
  bool _isDropdownVisible = false;
  String _selectedRawMaterialGroupItem = '';
  String _selectedUintItem = '';
  String _selectedStatus = 'Active';
  String _selectedRate = 'Normal Rate';
  String _selectedDesignation = 'Cashier';
  List<Map<String, dynamic>> comboItems = [];
  List<Map<String, dynamic>> rawMaterials = [];
  final _formKey = GlobalKey<FormState>();
  final _onlineProviderRateFormKey = GlobalKey<FormState>();
  final _formKey1 = GlobalKey<FormState>();
  var oldAreaName;

  int selectedRadioValue = 1;
  bool checkboxValue = false;
  bool supervisorCheckboxValue = false;
  bool activeCheckboxValue = true;
  bool defaultSelectionCheckboxValue = false;
  bool standAlone = false;
  String _deviceType = '';
  final TextEditingController userRemarksController = TextEditingController();
  final TextEditingController userPhoneController = TextEditingController();
  final TextEditingController userPasswordController = TextEditingController();
  final TextEditingController userRePasswordController =
      TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController extraOptionController = TextEditingController();
  final TextEditingController onlineProviderRateController =
      TextEditingController();
  final TextEditingController groupController = TextEditingController();
  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  final TextEditingController itemController = TextEditingController();

  final TextEditingController areaNameController = TextEditingController();
  final TextEditingController deliveryCostController = TextEditingController();
  final TextEditingController outletController = TextEditingController();

  final TextEditingController tableLocationController = TextEditingController();
  final TextEditingController tableOutletController = TextEditingController();

  final TextEditingController tableNameController = TextEditingController();
  final TextEditingController paymentModeController = TextEditingController();

  final TextEditingController itemNameController = TextEditingController();
  final TextEditingController itemCostPriceController = TextEditingController();
  final TextEditingController itemCodeController = TextEditingController();
  final TextEditingController normalSalePriceController =
      TextEditingController();
  final TextEditingController taxPercentageController = TextEditingController();
  final TextEditingController specialPriceController = TextEditingController();
  final TextEditingController comboItemController = TextEditingController();
  final TextEditingController extraChargeController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();

  final TextEditingController rawMaterialGroupController =
      TextEditingController();
  final TextEditingController unitController = TextEditingController();
  final TextEditingController purchaseRateController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController onlineProviderController =
      TextEditingController();
  final TextEditingController rawMaterialNameController =
      TextEditingController();
  final TextEditingController rawMaterialquantityController =
      TextEditingController();
  @override
  void initState() {
    super.initState();
    loadData(widget.action);

  }
  final DatabaseService databaseService = DatabaseService();

  Future<void> loadData(String action) async {
    switch (action) {
      case 'Item Groups':
        await loadGroups();
        break;
      case 'Item Brands':
        await loadBrands();
        break;
      case 'Bank':
        await loadBanks();
        break;
      case 'Taxes':
        await loadTaxes();
        break;
      case 'Expense Types':
        await loadExpenses();
        break;
      case 'Unit of Measurement':
        await loadUnits();
        break;
      case 'Items':
        await loadItems();
        break;
      case 'Suppliers':
        await loadSuppliers();
        break;
      case 'Customers':
        await loadCustomers();
        break;
      case 'Branches':
        await loadBranches();
        break;
      default:
        debugPrint("⚠️ Unknown action: $action");
    }
  }

  Future<void> loadGroups() async {
    data=[];
    try {
      final jsonString = await databaseService.listAll('Group Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        // ✅ replace the numeric flag with an Icon widget


        m['Show in Item Search'] =
        m['flgshowinitemsearch'] == 1 ? '✓' : '✗';
        m.remove('flgshowinitemsearch');
        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("data isssssssssssssssssssssss$data");
    } catch (e) {
      debugPrint('Error loading table: $e');
    }
  }
  Future<void> loadBrands() async {
    data=[];
    try {
      // Fetch all brands from the database
      final jsonString = await databaseService.listAll('Brand Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);
      print("decodedddddddd$decoded");

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        // Optional: If you have a flag for brands, you can replace it with a visual
        // Example: 'flgdeleted' → show '✓' or '✗'
        if (m.containsKey('flgdeleted')) {
          m['flgdeleted'] = m['flgdeleted'] == 0 ? '✓' : '✗';
          // m.remove('flgdeleted');
        }

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Loaded brands: $data");
    } catch (e) {
      debugPrint('Error loading brands: $e');
    }
  }
  Future<void> loadBanks() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Bank Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        // You can prettify fields if needed
        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Bank data: $data");
    } catch (e) {
      debugPrint('Error loading Bank Mst: $e');
    }
  }

  Future<void> loadTaxes() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Tax Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Tax data: $data");
    } catch (e) {
      debugPrint('Error loading Tax Mst: $e');
    }
  }

  Future<void> loadExpenses() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Expense Type Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        // Convert deleted flag
        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        // Format tax %
        if (m.containsKey('Tax Percentage')) {
          m['Tax Percentage'] = "${m['Tax Percentage']}%";
        }

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Expense data: $data");
    } catch (e) {
      debugPrint('Error loading Expense Type Mst: $e');
    }
  }
  Future<void> loadUnits() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Unit Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        m['Unit Code'] = m['Unit Name1'] ;


        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Unit data: $data");
    } catch (e) {
      debugPrint('Error loading Unit Mst: $e');
    }
  }

  Future<void> loadItems() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Item Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        // Format numbers
        if (m.containsKey('Sale Price')) {
          m['Sale Price'] = m['Sale Price']?.toStringAsFixed(2);
        }
        if (m.containsKey('Purchase Price')) {
          m['Purchase Price'] = m['Purchase Price']?.toStringAsFixed(2);
        }
        if (m.containsKey('Current Stock')) {
          m['Current Stock'] = m['Current Stock']?.toStringAsFixed(2);
        }

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Item data: $data");
    } catch (e) {
      debugPrint('Error loading Item Mst: $e');
    }
  }

  Future<void> loadSuppliers() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Supplier Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Supplier data: $data");
    } catch (e) {
      debugPrint('Error loading Supplier Mst: $e');
    }
  }

  Future<void> loadCustomers() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Customer Mst');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Customer data: $data");
    } catch (e) {
      debugPrint('Error loading Customer Mst: $e');
    }
  }
  Future<void> loadBranches() async {
    data = [];
    try {
      final jsonString = await databaseService.listAll('Mst Branch');
      final List<dynamic> decoded = jsonDecode(jsonString);

      final List<Map<String, dynamic>> mapped = decoded.map((row) {
        final m = Map<String, dynamic>.from(row);

        // Convert delete flag
        m['Deleted'] = m['flgdeleted'] == 1 ? '✓' : '✗';
        m.remove('flgdeleted');

        return m;
      }).toList();

      setState(() {
        data = mapped;
      });

      print("Branch data: $data");
    } catch (e) {
      debugPrint('Error loading Mst Branch: $e');
    }
  }





  // String _deviceType ='';

  final TextEditingController discountnameController = TextEditingController();
  final TextEditingController discountperController = TextEditingController();
  final TextEditingController fromDiscountController = TextEditingController();
  final TextEditingController toDiscountController = TextEditingController();

  TextEditingController getOrCreateController(
      String column, String initialValue, int index) {
    controllersMap.putIfAbsent(column, () => <int, TextEditingController>{});

    if (controllersMap[column]![index] == null) {
      controllersMap[column]![index] =
          TextEditingController(text: initialValue);
    }

    return controllersMap[column]![index]!;
  }

  String getMessageKey(String action) {
    switch (action) {
      case 'Item Departments':
        return 'Item Department Name';
      case 'Item Groups':
        return 'GroupName';
      case 'Delivery Area':
        return 'Area Name';
      case 'Payment Modes':
        // Add the key for Payment Modes if it's different
        return 'Card name';
      case 'Items':
        return 'Item Name';
      case 'Delivery Area':
        // Add the key for Delivery Area if it's different
        return 'DeliveryAreaKey';
      case 'Raw Material Group':
        // Add the key for Raw Material Group if it's different
        return 'RawMaterialGroupKey';
      case 'Raw Material':
        // Add the key for Raw Material if it's different
        return 'RawMaterialKey';
      case 'Tables':
        return 'Table No/Name';
      case 'Discount Voucher':
        return 'Discount Name';
      case 'Table Locations':
        // Add the key for Table Locations if it's different
        return 'Location name';
      case 'Users':
        return 'UserName';
      case 'Online Providers':
        return 'providerName';
      default:
        return ''; // Return an empty string or handle the default case accordingly
    }
  }

  List<dynamic> itemDepartmentList = [];
  List<String> itemDepartmentDiscountList = [];
  List<dynamic> itemDepartmentIDDiscountList = [];
  List<dynamic> unitList = [''];
  List<dynamic> unitIdList = [''];
  List<dynamic> RawMaterialGroupList = [''];
  List<dynamic> RawMaterialGroupIdList = [''];
  List<dynamic> TableLocationsList = [];
  List<dynamic> TableLocationsIDList = [];
  List<dynamic> itemGroupList = [];
  List<dynamic> itemGroupIDList = [];
  List<dynamic> itemDepartmentIdList = []; // Your list of dynamic elements

  bool _isFocused = true;
  var oldTableName;
  late List<Map<String, dynamic>> data1 = [];
  bool isChecked = false;

  toggleCheckbox(bool value) {
    setState(() {
      isChecked = value;
    });
  }

  @override
  dispose() {
    // departmentController.dispose();
    //  await databaseService.disconnect();
    super.dispose();
  }

  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();

  Widget buildDynamicDataTable() {
    return Flexible(
        flex: 5,
        child: Scrollbar(
            // isAlwaysShown: true,
            controller: _verticalController, // ✅ connect controller
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Container(
                width: double.infinity, // Occupy full width
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 1.0),
                  borderRadius: BorderRadius.circular(0),
                ),
                child: Padding(
                    padding: EdgeInsets.only(top: 0),
                    child: SingleChildScrollView(
                        child: DataTable(
                      showCheckboxColumn: false,
                      columns: getColumns(),
                      rows: getRows(),
                      dividerThickness: 1.5,
                      headingRowHeight: 30,
                      dataRowHeight: 40,
                      columnSpacing: 20,
                      horizontalMargin: 50,
                      headingRowColor: MaterialStateColor.resolveWith(
                          (states) => Colors.white),
                      dataRowColor: MaterialStateColor.resolveWith(
                          (states) => Colors.grey[100]!),
                      headingTextStyle:
                          const TextStyle(fontWeight: FontWeight.bold),
                      dataTextStyle: const TextStyle(
                          fontStyle: FontStyle.normal,
                          color: Colors.black,
                          fontWeight: FontWeight.w500),
                    ))),
              ),
            )));
  }

  Widget buildDynamicDataTable2(StateSetter setState) {
    return Flexible(
      flex: 5,
      child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            width: double.infinity, // Occupy full width
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 1.0),
              borderRadius: BorderRadius.circular(0),
            ),
            child: Padding(
                padding: EdgeInsets.only(top: 0),
                child: SingleChildScrollView(
                    child: DataTable(
                  showCheckboxColumn: false,
                  columns: getColumns2(),
                  rows: getRows2(context, setState),
                  dividerThickness: 1.5,
                  headingRowHeight: 30,
                  dataRowHeight: 40,
                  columnSpacing: 20,
                  horizontalMargin: 50,
                  headingRowColor:
                      MaterialStateColor.resolveWith((states) => Colors.white),
                  dataRowColor: MaterialStateColor.resolveWith(
                      (states) => Colors.grey[100]!),
                  headingTextStyle:
                      const TextStyle(fontWeight: FontWeight.bold),
                  dataTextStyle: const TextStyle(
                      fontStyle: FontStyle.normal,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                ))),
          )),
    );
  }

  Widget buildDynamicDataTable1(BuildContext context, StateSetter setState) {
    return SizedBox(
      width: 380,
      height: 110,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable: dataNotifier,
                builder: (context, data, child) {
                  return DataTable(
                    //showCheckboxColumn: false,
                    dividerThickness: 1.5,

                    headingRowHeight: 22,
                    dataRowHeight: 28,
                    columnSpacing: 15,
                    horizontalMargin: 10,
                    headingRowColor: MaterialStateColor.resolveWith(
                        (states) => Colors.white),
                    dataRowColor: MaterialStateColor.resolveWith(
                        (states) => Colors.white!),
                    // headingTextStyle: const TextStyle(fontWeight: FontWeight.bold),
                    // dataTextStyle: const TextStyle(
                    //     fontStyle: FontStyle.normal,
                    //     color: Colors.black,
                    //     fontWeight: FontWeight.w500),
                    columns: [
                      DataColumn(
                        label: Container(
                          // constraints: BoxConstraints(
                          //   maxWidth: 14, // Set the desired width for the checkbox column header
                          // ),
                          child: const SizedBox.shrink(), // Empty header cell
                        ),
                      ),
                      ...getColumns1(),
                    ],
                    rows: getRows1(context, setState),
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: Colors.grey,
                          width: 1.0,
                        ),
                      ),
                    ),
                  );
                })),
      ),
    );
  }

  List<DataColumn> getColumns2() {
    return columns2
        .map((String column) => DataColumn(
            label: Text(column, style: const TextStyle(fontSize: 10))))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.action == 'Item Groups') {
      title = 'Item Group';
      title1 = 'Group';

      columns = columns = [
        'Group Code',
        'Group Name',
        'Show in Item Search',
      ];
      message = 'This is the item group details page';
    } else if (widget.action == 'Items') {
      title = 'Item List';
      title1 = 'Item';

      columns = [
        'Group',
        'Sub-Group',
        'Item Code',
        'Item Name',
        'Brand',
        'Unit',
        'Sales Rate',
        'Pur. Rate',
        'Cost',
        'Tax %',
        'Stock'
      ];
      message = 'This is the item  details page';
    } else if (widget.action == 'Item Brands') {
      title = 'Item Brands';
      title1 = 'Brands';
      columns = [
        'Brand Name',
        'flgdeleted',
      ];

      message = 'This is the item  brands page';
    } else if (widget.action == 'Users') {
      title = 'Users';
      title1 = 'User';
      columns = [
        'UserCode',
        'UserName',
        'Designation',
        'Phone',
        'Admin',
        'Active',
        'Address',
        'Remarks'
      ];
    } else if (widget.action == 'Customer') {
      title = 'Customer List';
      title1 = 'Customer';
      columns = [
        'Code',
        'Customer Name',
        'VAT No.',
        'mobile',
        'ID Card No.',
        'Fax',
        'Email',
        'Phone1',
        'Address',
        'Balance',
        'Credit Allowed',
        'Credit Limit',
        'remarks'
      ];
    } else if (widget.action == 'Bank') {
      title = 'Bank Details';
      title1 = 'Bank';
      columns = ['Bank ID', 'Bank Name', 'flgdeleted'];
    } else if (widget.action == 'Taxes') {
      title = 'Taxes';
      title1 = 'Tax';
      columns = ['Tax name', 'Tax %', 'Remarks'];
    } else if (widget.action == 'Expense Types') {
      title = 'Expense Types';
      title1 = 'Expense';
      columns = ['Expense Type Name'];
    } else if (widget.action == 'Branches') {
      title = 'Branch List';
      title1 = 'Branch';
      columns = ['Group Code', 'Group Name'];
    } else if (widget.action == 'Raw Material Group') {
      title = 'Raw Material Group';

      columns = ['Raw Material Group Name'];
    } else if (widget.action == 'Raw Material') {
      title = 'Raw Material';
      title1 = 'Material';
      columns = [
        'Group',
        'Raw Material',
        'Unit',
        'Purchase Rate',
        'Tax%',
        'Opening Stock',
        'Default Supplier'
      ];
    } else if (widget.action == 'Supplier') {
      title = 'Supplier';

      title1 = 'Supplier';
      columns = [
        'Supplier Name',
        'Phone1',
        'Fax',
        'VAT No.',
        'Mobile',
        'Email',
        'Balance to Pay',
        'Address',
        'Remark'
      ];
    } else if (widget.action == 'Unit of Measurement') {
      title = 'Unit of Measurement';
      title1 = 'Unit';


      columns = ['Unit Code'];
    } else {
      title = '';
      message = '';
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        // Handle tap on Scaffold (optional)
      },
      child: DefaultTabController(
        length: 2,
        initialIndex: 0,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,

            toolbarHeight: 10,
            // titleSpacing: 0,
            elevation: 0,

            flexibleSpace: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(0),
              ),
              child: Row(children: [
                Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Image.asset('assets/images/d1.png')),
                Padding(
                    padding: EdgeInsets.only(left: 2),
                    child: Text(title,
                        style: const TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w500))),
                Spacer(),
                Container(
                    width: 50,
                    child: TextButton(
                      child: Image.asset('assets/images/min.png'),
                      onPressed: () {
                        // Add your minimize logic here
                      },
                    )),
                Container(
                    width: 50,
                    child: TextButton(
                      child: Image.asset('assets/images/max.png'),
                      onPressed: () {
                        // Add your minimize logic here
                      },
                    )),
                Container(
                    width: 50,
                    child: TextButton(
                      child: Image.asset('assets/images/cl.png'),
                      onPressed: () {
                        // Navigator.pop(context);
                        // Add your minimize logic here
                      },
                    )),
              ]),
            ),
            bottom: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                      padding: EdgeInsets.only(left: 8),
                      child: SizedBox(
                          width: 195,
                          height: 30,
                          child: TabBar(
                            //  controller: _tabController,
                            labelColor: Colors.blue,
                            unselectedLabelColor: Colors.grey,
                            indicator: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                    color: Colors
                                        .grey.shade300), // Top border only
                                right: BorderSide(color: Colors.grey.shade300),
                                left: BorderSide(color: Colors.grey.shade300),
                                bottom: BorderSide(color: Colors.grey.shade200),

                                // bottom:_currentIndex==0?BorderSide(color: Colors.white):BorderSide(color: Colors.grey)
                              ),
                              color: Colors
                                  .white, // Set the color of the indicator
                              // borderRadius: BorderRadius.circular(5), // Set the border radius
                            ),
                            onTap: (index) {
                              setState(() {
                                _currentIndex =
                                    index; // Update the selected tab index
                                if (_currentIndex == 0) {
                                  setState(() {
                                    _searchController.text = '';
                                  });
                                  // if(widget.action == 'Items') {
                                  //   setState((){
                                  //     ListItemsInStandAloneDevice(); });
                                  // }
                                }
                              });
                            },

                            tabs: <Widget>[
                              Tab(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    color: _currentIndex == 0
                                        ? Colors.blue
                                        : Colors.black, // Text color
                                    fontSize: 12, // Font size
                                    fontWeight: FontWeight.w400, // Font weight
                                  ),
                                ),
                              ),
                              Tab(
                                child: Text(
                                  'Search',
                                  style: TextStyle(
                                    color: _currentIndex == 1
                                        ? Colors.blue
                                        : Colors.black, // Text color
                                    fontSize: 12, // Font size
                                    fontWeight: FontWeight.w400, // Font weight
                                  ),
                                ),
                              )
                            ],

                            // isScrollable: true,
                            // indicatorColor: Colors.white,
                            // indicatorWeight: 4,
                          ))),
                )),
          ),
          body: Column(
            children: [
              _currentIndex == 0
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 1.0, right: 1.0),
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            height: (Platform.isWindows)
                                ? MediaQuery.of(context).size.height * 0.125
                                : MediaQuery.of(context).size.height * 0.13,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1.0,
                              ),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(0),
                            ),
                            child: Row(
                              children: [
                                Column(children: [
                                  Row(children: [
                                    InkWell(
                                      onTap: () async {
                                        setState(() {
                                          _click = 0;
                                        });
                                        if (widget.action == 'Item Groups') {
                                          print("loooooooooooooooooooooo");
                                          final saved = await showGroupDialog(context);
                                          if(saved == true) {
                                            setState(() {
                                              loadData(widget.action);   // ✅ refresh only if actually saved
                                            });
                                          }
                                        } else if (widget.action == 'Items') {
                                          showItemDetailsDialog(context);
                                        } else if (widget.action ==
                                            'Item Brands') {
                                          final saved = await showAddMasterDialog(context, 'Brand');
                                          if (saved != null && saved.isNotEmpty) {
                                            setState(() {
                                              loadData(widget.action); // refresh only if actually saved
                                            });
                                          }

                                        }
                                        else if (widget.action ==
                                            'Unit of Measurement') {
                                          final saved = await showAddMasterDialog(context,'Unit');
                                          print("loooooooooooo");
                                          print(saved);
                                          if (saved != null) {
                                            setState(() {
                                              loadData(widget.action); // refresh only if actually saved
                                            });
                                          }
                                        }
                                        else if (widget.action ==
                                            'Bank') {
                                          final saved = await showAddMasterDialog(context,'Bank');
                                          if (saved != null) {
                                            setState(() {
                                              loadData(widget.action); // refresh only if actually saved
                                            });
                                          }
                                        }
                                        else if (widget.action ==
                                            'Supplier') {
                                          showSupplierEntryDialog(context);
                                        }
                                        else if (widget.action ==
                                            'Customer') {
                                          showCustomerEntryDialog(context);
                                        }
                                        else if (widget.action ==
                                            'Taxes') {
                                          showAddModifyTaxDialog(context);
                                        }
                                        else if (widget.action ==
                                            'Expense Types') {
                                          showAddModifyExpenseTypeDialog(context);
                                        }
                                        else if (widget.action ==
                                            'Branches') {
                                          showBranchEntryDialog(context);
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/d2.png',
                                                width: 34, height: 34),
                                            const SizedBox(height: 2),
                                            Text("New\n$title1",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Modify Group Button
                                    InkWell(
                                      onTap: () async {
                                        try {
                                          // Add your modify logic here
                                          if (widget.action == 'Item Groups') {
                                            print("loooooooooooooooooooooo");
                                            if (_selectedRows.isNotEmpty) {
                                              int i = _selectedRows.first;
                                              final saved = await showGroupDialog(context, group: data[i]);
                                              if (saved == true) {
                                                setState(() {
                                                  loadData(widget.action);   // ✅ refresh only if actually saved
                                                });
                                              }

                                            }
                                          } else if (widget.action == 'Items') {
                                            showItemDetailsDialog(context);
                                          } else if (widget.action ==
                                              'Item Brands') {
                                            if (_selectedRows.isNotEmpty) {
                                              int i = _selectedRows.first;
                                              final saved = await showAddMasterDialog(context, 'Brand',master:data[i]);
                                              if (saved != null && saved.isNotEmpty) {
                                                setState(() {
                                                  loadData(widget.action); // refresh only if actually saved
                                                });
                                              }

                                            }
                                          }
                                          else if (widget.action ==
                                              'Unit of Measurement') {
                                            int i = _selectedRows.first;
                                            final saved = await showAddMasterDialog(context,'Unit',master:data[i]);
                                            if (saved != null) {
                                              setState(() {
                                                loadData(widget.action); // refresh only if actually saved
                                              });
                                            }
                                          }else if (widget.action ==
                                              'Bank') {
                                            int i = _selectedRows.first;
                                            final saved = await showAddMasterDialog(context,'Bank',master:data[i]);
                                            print("saveddddddd$saved");
                                            if (saved != null) {
                                              setState(() {
                                                loadData(widget.action); // refresh only if actually saved
                                              });
                                            }
                                          }
                                          else if (widget.action ==
                                              'Supplier') {
                                            showSupplierEntryDialog(context);
                                          }
                                          else if (widget.action ==
                                              'Customer') {
                                          showCustomerEntryDialog(context);
                                          }
                                          else if (widget.action ==
                                              'Taxes') {
                                            showAddModifyTaxDialog(context);
                                          }
                                          else if (widget.action ==
                                              'Expense Types') {
                                            showAddModifyExpenseTypeDialog(context);
                                          }
                                          else if (widget.action ==
                                              'Branches') {
                                            showBranchEntryDialog(context);
                                          }
                                        } catch (e) {
                                          // Handle error
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/d3.png',
                                                width: 34, height: 34),
                                            const SizedBox(height: 2),
                                            Text("Modify\n$title1",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Remove Group Button
                                    InkWell(
                                      onTap: () {
                                        print(_selectedRows);
                                        if (_selectedRows.isNotEmpty) {
                                          int i = _selectedRows.first;
                                          showRemoveModal(context, i);
                                        }
                                        setState(() {
                                          _click = 0;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/d4.png',
                                                width: 34, height: 34),
                                            const SizedBox(height: 2),
                                            Text("Remove\n$title1",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Sub Group Button
                                    Container(
                                      width: 1.0,
                                      height: 80,
                                      color: Colors.blue.shade700,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        if (widget.action == 'Item Groups') {
                                          print("loooooooooooooooooooooo");
                                          showSubGroupDialog(context);
                                        }

                                        setState(() {
                                          _click = 0;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/z1.png',
                                                width: 32, height: 32),
                                            const SizedBox(height: 2),
                                            Text("Sub\n$title1",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Vertical Separator - Short

                                    // Groups Section Label with dropdown indicator

                                    // Vertical Separator - Tall
                                    Container(
                                      width: 1.0,
                                      height: 80,
                                      color: Colors.blue.shade900,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                    ),

                                    // Search Button
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _currentIndex = 1;
                                          _click = 1;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/d5.png',
                                                width: 40, height: 40),
                                            const SizedBox(height: 2),
                                            const Text("Search",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: 1.0,
                                      height: 80,
                                      color: Colors.blue.shade700,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                    ),

                                    // Print Button
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _currentIndex = 1;
                                          _click = 1;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/z2.png',
                                                width: 50, height: 50),
                                            const SizedBox(height: 2),
                                            const Text("Print",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Print Preview Button
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _currentIndex = 1;
                                          _click = 1;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/images/z3.png',
                                                width: 50, height: 50),
                                            // const SizedBox(height: 2),
                                            const Text("Print\nPreview",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                            //   const SizedBox(height: 2),
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // Text("Close",
                                                //     style: TextStyle(
                                                //         fontSize: 12,
                                                //         fontWeight: FontWeight.w600,
                                                //         color: Colors.grey.shade700)),
                                                const SizedBox(width: 35),
                                                Image.asset(
                                                    'assets/images/icon.png',
                                                    width: 18,
                                                    height: 18),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ]),
                                  Text(widget.action,
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey.shade700)),
                                ]),
                                // New Group Button

                                // Vertical Separator - Short
                                Container(
                                  width: 1.5,
                                  height: 100,
                                  color: Colors.blue.shade900,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 2.0),
                                ),

                                // Close Button with dropdown indicator
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      _click = 3;
                                    });

                                    loadData(widget.action);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset('assets/images/d6.png',
                                            width: 34, height: 34),
                                        const SizedBox(height: 4),
                                        const Text("Refresh\nList",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500)),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text("Refresh",
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        Colors.grey.shade700)),
                                            const SizedBox(width: 4),
                                            (_click == 3)
                                                ? Container()
                                                : Image.asset(
                                                    'assets/images/icon.png',
                                                    width: 18,
                                                    height: 18),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                // Vertical Separator - Tall
                                Container(
                                  width: 1.5,
                                  height: 100,
                                  color: Colors.blue.shade900,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 2.0),
                                ),

                                // Close Button with dropdown indicator
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      _click = 3;
                                    });
                                    Navigator.of(context).pop();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset('assets/images/d8.png',
                                            width: 34, height: 34),
                                        const SizedBox(height: 4),
                                        const Text("Close",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500)),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text("Close",
                                                style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        Colors.grey.shade700)),
                                            const SizedBox(width: 4),
                                            Image.asset(
                                                'assets/images/icon.png',
                                                width: 18,
                                                height: 18),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                // Final Vertical Separator - Tall
                                Container(
                                  width: 1.5,
                                  height: 100,
                                  color: Colors.blue.shade900,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 2.0),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Padding(
                            padding:
                                const EdgeInsets.only(left: 1.0, right: 1.0),
                            child: Container(
                                width: MediaQuery.of(context).size.width,
                                height:
                                    MediaQuery.of(context).size.height * 0.12,
                                // height: MediaQuery.of(context).size.height*0.5,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(0),
                                  border: Border.all(
                                    color: Colors.grey, // Border color
                                    width: 1.0, // Border width
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start, // Align children to the start of the column
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                "Search What:",
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              SizedBox(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.006,
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.11, // Adjusted width
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.035,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12.0),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: Colors.blue),
                                                ),
                                                child: DropdownButton<String>(
                                                  value: selectedOption,
                                                  underline: Container(),
                                                  onChanged: (newValue) {
                                                    setState(() {
                                                      selectedOption =
                                                          newValue!;
                                                    });
                                                  },
                                                  items: options.map<
                                                      DropdownMenuItem<String>>(
                                                    (String value) {
                                                      return DropdownMenuItem<
                                                          String>(
                                                        value: value,
                                                        child: Text(value),
                                                      );
                                                    },
                                                  ).toList(),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                              height:
                                                  8), // Add some spacing between the rows
                                          Row(
                                            children: [
                                              Text(
                                                "Criteria :  ",
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              SizedBox(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.02,
                                              ),
                                              Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.11, // Adjusted width
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.035,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.blue),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 8.0),
                                                  child: TextField(
                                                    controller:
                                                        _searchController,
                                                    onChanged: (value) async {},
                                                    decoration: InputDecoration(
                                                      border: InputBorder.none,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width:
                                            1.0, // Adjust the width as needed
                                        height:
                                            80, // Adjust the height as neededCr
                                        color: Colors.lightBlue,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: InkWell(
                                          onTap: () async {},
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                  'assets/images/tick.png'),
                                              Text("Filter"),
                                            ],
                                          )),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              _currentIndex = 0;
                                            });
                                            if (widget.action == 'Items') {
                                              setState(() {});
                                            }
                                          },
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                  'assets/images/sales21.png'),
                                              Text("Cancel"),
                                            ],
                                          )),
                                    ),
                                    Container(
                                      width: 1.0, // Adjust the width as needed
                                      height:
                                          90.0, // Adjust the height as needed
                                      color: Colors.blue[900],
                                    )
                                  ],
                                ))),
                      ],
                    ),
              SizedBox(height: 2.0),
              Container(
                width: double.infinity, // Occupy full width
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.0),
                  borderRadius: BorderRadius.circular(0),
                ),
              ),
              buildDynamicDataTable(),
            ],
          ),
        ),
      ),
    );
  }

  List<DataColumn> getColumns() {
    return columns.map((column) {
      return DataColumn(
        label: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 2.0),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: Colors.grey, width: 1.0),
            ),
          ),
          child: Padding(
              padding: EdgeInsets.only(left: 5),
              child: Text(
                column,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              )),
        ),
      );
    }).toList();
  }

  bool selectRowTextColor = false;
  List<DataRow> getRows() {
    return data
        .where((column) => column != "ID")
        .map((Map<String, dynamic> item) {
      final index = data.indexOf(item);

      final isSelected = _selectedRows.contains(index);

      // Determine whether to show the arrow icon
      final bool isFirstSelected = isSelected && index == _selectedRows.first;

      List<DataCell> cells = columns
          .map((String column) => DataCell(
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: Colors.grey, width: 1.0),
                    ),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          item[column].toString().toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ))
          .toList();

      return DataRow(
        cells: cells,
        selected: isSelected,
        onSelectChanged: (newValue) {
          setState(() {
            if (newValue == true) {
              _selectedRows.clear();
              _selectedRows.add(index);
            } else {
              _selectedRows.remove(index);
            }
          });
        },
        color: MaterialStateProperty.resolveWith<Color?>(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.selected)) {
              selectRowTextColor = true;
              return Colors.blue; // Set color for selected rows
            }
            return null; // Use default color for unselected rows
          },
        ),
      );
    }).toList();
  }

  List<DataRow> getRows2(BuildContext context, StateSetter setState) {
    return data2.map((Map<String, dynamic> item) {
      //  _selectedRows1.clear();
      final index = data2.indexOf(item);
      final isSelected = _selectedRows1.contains(index);
      List<DataCell> cells = columns2
          .map((String column) => DataCell(
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: Colors.grey, width: 1.0),
                    ),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          item[column].toString().toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ))
          .toList();

      return DataRow(
        cells: cells,
        selected: isSelected,
        onSelectChanged: (newValue) {
          setState(() {
            if (newValue == true) {
              _selectedRows1.clear();
              _selectedRows1.add(index);
            } else {
              _selectedRows1.remove(index);
            }
          });
        },
        color: MaterialStateProperty.resolveWith<Color?>(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.selected)) {
              return Colors.blue; // Set color for selected rows
            }
            return null; // Use default color for unselected rows
          },
        ),
      );
    }).toList();
  }

  List<DataColumn> getColumns1() {
    return columns1.map((column) {
      return DataColumn(
        label: Container(
          height: 22,

          //  padding: const EdgeInsets.symmetric(horizontal: 2.0),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: Colors.grey.shade600, width: 1.0),
            ),
          ),
          child: Padding(
              padding: EdgeInsets.only(left: 2),
              child: Text(
                column,
                style: TextStyle(
                  fontSize: 10,
                  //fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              )),
        ),
      );
    }).toList();
  }

  List<DataRow> getRows1(BuildContext context, StateSetter setState) {
    return data1.map((Map<String, dynamic> item) {
      final index = data1.indexOf(item);
      final isSelected = _selectedRows2.contains(index);

      List<DataCell> cells = columns1.map((String column) {
        bool isEditable = column == 'Rate';

        return DataCell(
          isEditable
              ? GestureDetector(
                  onTap: () {
                    // Handle the tap on the editable cell
                  },
                  child: Container(
                    height: 28,
                    //width:30,
                    width: 100,
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(color: Colors.grey, width: 1.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: TextFormField(
                        controller: getOrCreateController(
                            column, item[column].toString(), index),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                        ),
                        onChanged: (value) {
                          setState(() {
                            // Update the data when the text changes
                            data1[index][column] = value;
                          });
                        },
                      ),
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: () {
                    // Handle the tap on the non-editable cell (e.g., show details or perform some action)
                  },
                  child: Container(
                    height: 28,
                    width: 100,
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(color: Colors.grey, width: 1.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Text(
                        item[column].toString(),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
        );
      }).toList();

      cells.insert(
          0,
          DataCell(
            Container(
              // constraints: BoxConstraints(
              //   maxWidth: 14, // Set the same width for the checkbox cells
              // ),
              width: 10, // Adjust the width as needed
              child: Checkbox(
                value: isSelected,
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedRows2.add(index);
                      _removeRows2.remove(index);
                    } else {
                      _selectedRows2.remove(index);
                      _removeRows2.add(index);
                    }
                  });
                },
              ),
            ),
          ));

      return DataRow(
        cells: cells,
        selected: isSelected,
        // onSelectChanged: (newValue) {
        //   setState(() {
        //     if (newValue == true) {
        //       // _selectedRows2.clear(s);
        //       _selectedRows2.add(index);
        //       if (!_selectedRows2.contains(index)) {
        //         _removeRows2.remove(index);
        //       }
        //     } else {
        //       _selectedRows2.remove(index);
        //       _removeRows2.add(index);
        //     }
        //   });
        // },
      );
    }).toList();
  }

  _showAddDepartmentModal(context, String action) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: (Platform.isWindows)
                ? 150
                : MediaQuery.sizeOf(context).height * 0.25,
            width: 380,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  toolbarHeight: 25,
                  elevation: 0,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  title: Row(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'Elixir POS',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Spacer(),
                      Container(
                          width: 20,
                          //padding: const EdgeInsets.only(right:2.0),
                          child: IconButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                          )),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Enter New Department',
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // const SizedBox(height: 4.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows)
                                ? 22
                                : MediaQuery.sizeOf(context).height * 0.04,
                            width: 63,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              border: Border.all(
                                color: Colors.blue,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                // TODO: Implement button logic
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows)
                                ? 22
                                : MediaQuery.sizeOf(context).height * 0.04,
                            width: 63,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              border: Border.all(
                                color: Colors.black38,
                                width: 1.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                // TODO: Implement button logic
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 1.0,
                            ),
                          ),
                          child: Form(
                            key: _formKey,
                            child: Padding(
                                padding: EdgeInsets.only(
                                    bottom: (Platform.isWindows) ? 8.0 : 2.0,
                                    left: 5),
                                child: TextFormField(
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(
                                          r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                    ),
                                  ],
                                  onEditingComplete: () async {},
                                  autofocus: true,
                                  // controller: departmentController,
                                  style: TextStyle(
                                    fontSize: 12, // Customize the font size
                                    color: Colors
                                        .black, // Customize the text color
                                    fontWeight: FontWeight
                                        .w500, // Customize the font weight
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                  ),
                                )),
                          ),
                        ),
                      ),

                      //const SizedBox(height: 15.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddRawMaterialGroupModal(context, String action) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 190,
            width: 380,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: const Text(
                    'Raw Material Group',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Enter Raw Material Group',
                        style: TextStyle(
                          fontSize: 10.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: 20,
                            width: 50,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                // TODO: Implement button logic
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: 20,
                            width: 50,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black38,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                // TODO: Implement button logic
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 2.0,
                            ),
                          ),
                          child: Form(
                            key: _formKey,
                            child: TextFormField(
                              // controller: rawMaterialGroupController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the department name';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                // hintText: 'Department',
                              ),
                              onChanged: (hasFocus) {
                                setState(() {
                                  _isFocused = true;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showDeleteModal(context, String text) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 500,
            width: 700,
            color: Colors.grey[700],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Elixir POS',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 420,
                            width: 660,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 350,
                                width: 550,

                                // color: Colors.grey[200],
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          text,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 60),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: 40,
                                          width: 200,
                                          color: Colors.black38,
                                          // decoration: BoxDecoration(
                                          //   border: Border.all(
                                          //     color:  Colors.black38,
                                          //     width: 2.0,
                                          //   ),

                                          // ),
                                          child: TextButton(
                                            onPressed: () {
                                              // TODO: Implement button logic
                                              setState(() {
                                                print("dataaaaaaaaaaaa");
                                                loadData(widget.action); // refresh only if actually saved
                                              });

                                              Navigator.of(context).pop();
                                              Navigator.of(context).pop();
                                            },
                                            child: const Text(
                                              'OK',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            height: 40,
                                            width: 200,
                                            // color: Colors.grey[200],
                                            color: Colors.black38,

                                            child: TextButton(
                                              onPressed: () {
                                                // TODO: Implement button logic
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text(
                                                'Cancel',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddUnitModal(context, String action) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 190,
            width: 380,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: const Text(
                    'Add/ Modify Unit',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Enter Unit',
                        style: TextStyle(
                          fontSize: 10.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: 20,
                            width: 50,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                // TODO: Implement button logic
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: 20,
                            width: 50,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black38,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                // TODO: Implement button logic
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 2.0,
                            ),
                          ),
                          child: Form(
                            key: _formKey,
                            child: TextFormField(
                              controller: unitController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the unit';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                // hintText: 'Department',
                              ),
                              onChanged: (hasFocus) {
                                setState(() {
                                  _isFocused = true;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddExtraOptionsModal(context, String action) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: (Platform.isWindows) ? 190 : 210,
            width: 380,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  title: const Text(
                    'Item Extra Option Entry',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Enter Extra Option',
                        style: TextStyle(
                          fontSize: 10.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows) ? 20 : 30,
                            width: 53,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.blue,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                // TODO: Implement button logic
                                if (_formKey1.currentState!.validate()) {
                                  try {
                                    String? enteredBy = 'Cashier';

                                    DateTime currentDate = DateTime.now();
                                    DateTime currentDateOnly = DateTime(
                                        currentDate.year,
                                        currentDate.month,
                                        currentDate.day);
                                  } catch (e) {
                                    // Default value if the file is not found or there is an error

                                    // Return a default value in case of an error
                                  }
                                }
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows) ? 20 : 30,
                            width: 53,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black38,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                // TODO: Implement button logic
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 2.0,
                            ),
                          ),
                          child: Form(
                            key: _formKey1,
                            child: Padding(
                                padding: EdgeInsets.only(
                                    bottom: (Platform.isWindows) ? 5 : 0),
                                child: TextFormField(
                                  autofocus: true,
                                  // controller: extraOptionController,
                                  onEditingComplete: () async {},
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter the extra option name';
                                    }
                                    return null;
                                  },
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    // hintText: 'Department',
                                  ),
                                  onChanged: (hasFocus) {
                                    setState(() {
                                      _isFocused = true;
                                    });
                                  },
                                )),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showExtraOptionsModal(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext dialogContext) {
        return Dialog(
          child: StatefulBuilder(
              builder: (BuildContext builderContext, StateSetter setState) {
            return DefaultTabController(
              length: 2,
              initialIndex: 0,
              child: Scaffold(
                appBar: AppBar(
                  backgroundColor: Colors.white,
                  // automaticallyImplyLeading: false,
                  //leading:Image.asset('assets/images/d1.png'),
                  //titleSpacing: 0,
                  toolbarHeight: 10,
                  // titleSpacing: 0,
                  elevation: 0,

                  // leading: Image.asset('assets/images/d1.png'),
                  // title:
                  //   Text(title,
                  //       style: const TextStyle(color: Colors.black, fontSize: 12)),

                  flexibleSpace: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(0),
                      // boxShadow: const <BoxShadow>[
                      //   BoxShadow(
                      //       color: Colors.black54, blurRadius: 3, offset: Offset(2, 3))
                      // ],
                    ),
                    child: Row(children: [
                      Padding(
                          padding: EdgeInsets.only(left: 4),
                          child: Image.asset('assets/images/d1.png')),
                      Padding(
                          padding: EdgeInsets.only(left: 2),
                          child: Text('Items Extra OPtions',
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500))),
                      Spacer(),
                      Container(
                          width: 50,
                          child: TextButton(
                            child: Image.asset('assets/images/cl.png'),
                            onPressed: () async {
                              // Navigator.pop(context);

                              // Add your minimize logic here
                            },
                          )),
                    ]),
                  ),
                  bottom: PreferredSize(
                      preferredSize: Size.fromHeight(kToolbarHeight),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                            padding: EdgeInsets.only(left: 8),
                            child: SizedBox(
                                width: 195,
                                height: 30,
                                child: TabBar(
                                  //  controller: _tabController,
                                  labelColor: Colors.blue,
                                  unselectedLabelColor: Colors.grey,
                                  indicator: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                          color: Colors.grey
                                              .shade300), // Top border only
                                      right: BorderSide(
                                          color: Colors.grey.shade300),
                                      left: BorderSide(
                                          color: Colors.grey.shade300),
                                      bottom: BorderSide(
                                          color: Colors.grey.shade200),

                                      // bottom:_currentIndex==0?BorderSide(color: Colors.white):BorderSide(color: Colors.grey)
                                    ),
                                    color: Colors
                                        .white, // Set the color of the indicator
                                    // borderRadius: BorderRadius.circular(5), // Set the border radius
                                  ),
                                  onTap: (index) {
                                    setState(() {
                                      _currentIndex =
                                          index; // Update the selected tab index
                                    });
                                  },

                                  // indicator: UnderlineTabIndicator(
                                  //   borderSide: const BorderSide(width: 5.0, color: Colors.white),
                                  //   insets: EdgeInsets.symmetric(
                                  //       horizontal: MediaQuery.of(context).size.width * 0.2),
                                  // ),
                                  tabs: <Widget>[
                                    Tab(
                                      child: Text(
                                        'Options',
                                        style: TextStyle(
                                          color: _currentIndex == 0
                                              ? Colors.blue
                                              : Colors.black, // Text color
                                          fontSize: 12, // Font size
                                          fontWeight:
                                              FontWeight.w400, // Font weight
                                        ),
                                      ),
                                    ),
                                    Tab(
                                      child: Text(
                                        'Search',
                                        style: TextStyle(
                                          color: _currentIndex == 1
                                              ? Colors.blue
                                              : Colors.black, // Text color
                                          fontSize: 12, // Font size
                                          fontWeight:
                                              FontWeight.w400, // Font weight
                                        ),
                                      ),
                                    )
                                  ],

                                  // isScrollable: true,
                                  // indicatorColor: Colors.white,
                                  // indicatorWeight: 4,
                                ))),
                      )),
                ),
                body: Column(
                  children: [
                    _currentIndex == 0
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 1.0, right: 1.0),
                                child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: MediaQuery.of(context).size.height *
                                        0.15,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors
                                            .grey.shade300, // Border color
                                        width: 1.0, // Border width
                                      ),
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    child: Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            _showAddExtraOptionsModal(
                                                context, 'Add');
                                            setState(() {
                                              _click = 0;
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/d2.png'),
                                                const Text("New",
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                              ],
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () async {
                                            setState(() {
                                              _click = 0;
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/d3.png'),
                                                const Text("Modify",
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                              ],
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            int i = _selectedRows1.first;
                                            //                                       // _extraOptionController.text= data2[i]['Extra Option Name'];
                                            showExtraOptionemoveModal(
                                                context, i);
                                            setState(() {
                                              _click = 0;
                                              //  setState(() {

                                              //   });
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/d4.png'),
                                                const Text("Remove",
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                                SizedBox(height: 12),
                                                Row(children: [
                                                  Text("Department",
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors
                                                              .grey.shade800)),
                                                  (_click == 0)
                                                      ? Container()
                                                      : Image.asset(
                                                          'assets/images/icon.png'),
                                                ]),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding:
                                              const EdgeInsets.only(top: 10.0),
                                          width:
                                              1.0, // Adjust the width as needed
                                          height:
                                              60, // Adjust the height as needed
                                          color: Colors.blueGrey,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              _currentIndex = 1;
                                              _click = 1;
                                            });
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/d5.png'),
                                                const Text("Search",
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width:
                                              1.0, // Adjust the width as needed
                                          height:
                                              90.0, // Adjust the height as needed
                                          color: Colors.blue[900],
                                        ),
                                        InkWell(
                                          onTap: () {},
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/d6.png'),
                                                const Text("Refresh",
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                                SizedBox(height: 14),
                                                Row(children: [
                                                  Text("Refresh",
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors
                                                              .grey.shade800)),
                                                  (_click == 2)
                                                      ? Container()
                                                      : Image.asset(
                                                          'assets/images/icon.png'),
                                                ]),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width:
                                              1.0, // Adjust the width as needed
                                          height:
                                              90.0, // Adjust the height as needed
                                          color: Colors.blue[900],
                                        ),
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              _click =
                                                  3; // update the state first
                                            });
                                            Navigator.of(context)
                                                .pop(); // then close the dialog
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/d8.png'),
                                                const Text(
                                                  "Close",
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Close",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors
                                                            .grey.shade800,
                                                      ),
                                                    ),
                                                    (_click == 3)
                                                        ? Container()
                                                        : Image.asset(
                                                            'assets/images/icon.png'),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width:
                                              1.0, // Adjust the width as needed
                                          height:
                                              90.0, // Adjust the height as needed
                                          color: Colors.blue[900],
                                        )
                                      ],
                                    )),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              Padding(
                                  padding: const EdgeInsets.only(
                                      left: 1.0, right: 1.0),
                                  child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.1,
                                      // height: MediaQuery.of(context).size.height*0.5,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(0),
                                        border: Border.all(
                                          color: Colors.grey, // Border color
                                          width: 1.0, // Border width
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .start, // Align children to the start of the column
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Search What:",
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.006,
                                                    ),
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.1, // Adjusted width
                                                      height: MediaQuery.sizeOf(
                                                                  context)
                                                              .height *
                                                          0.02,
                                                      padding: const EdgeInsets
                                                              .symmetric(
                                                          horizontal: 12.0),
                                                      decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: Colors.blue),
                                                      ),
                                                      child: DropdownButton<
                                                          String>(
                                                        value: selectedOption,
                                                        underline: Container(),
                                                        onChanged: (newValue) {
                                                          setState(() {
                                                            selectedOption =
                                                                newValue!;
                                                          });
                                                        },
                                                        items: options.map<
                                                            DropdownMenuItem<
                                                                String>>(
                                                          (String value) {
                                                            return DropdownMenuItem<
                                                                String>(
                                                              value: value,
                                                              child:
                                                                  Text(value),
                                                            );
                                                          },
                                                        ).toList(),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                    height:
                                                        4), // Add some spacing between the rows
                                                Row(
                                                  children: [
                                                    Text(
                                                      "Criteria:",
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.02,
                                                    ),
                                                    Container(
                                                      width: MediaQuery.sizeOf(
                                                                  context)
                                                              .width *
                                                          0.1, // Adjusted width
                                                      height: MediaQuery.sizeOf(
                                                                  context)
                                                              .height *
                                                          0.02,
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        border: Border.all(
                                                            color: Colors.blue),
                                                      ),
                                                      child: Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    8.0),
                                                        child: TextField(
                                                          autofocus: true,
                                                          // controller: _textEditingController,
                                                          decoration:
                                                              InputDecoration(
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              width:
                                                  1.0, // Adjust the width as needed
                                              height:
                                                  80, // Adjust the height as needed
                                              color: Colors.lightBlue,
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/tick.png'),
                                                Text("Filter"),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                    'assets/images/sales21.png'),
                                                Text("Cancel"),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            width:
                                                1.0, // Adjust the width as needed
                                            height:
                                                90.0, // Adjust the height as needed
                                            color: Colors.blue[900],
                                          )
                                        ],
                                      ))),
                            ],
                          ),
                    SizedBox(height: 2.0),
                    Container(
                      width: double.infinity, // Occupy full width
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1.0),
                        borderRadius: BorderRadius.circular(0),
                      ),
                    ),
                    buildDynamicDataTable2(setState),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildTextFieldRow({
    required String label,
    TextEditingController? controller,
  }) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(6.0),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          // height: 24,
          // width: 290,
          height: (Platform.isWindows)
              ? MediaQuery.of(context).size.height * 0.03
              : MediaQuery.of(context).size.height *
                  0.04, // Example: 3% of the screen height
          width: (Platform.isWindows)
              ? MediaQuery.of(context).size.width * 0.12
              : MediaQuery.of(context).size.width *
                  0.24, // Example: 75% of the screen width
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade500,
              width: 1,
            ),
            color: Colors.white,
          ),
          child: Padding(
              padding: EdgeInsets.only(
                  left: 2,
                  bottom: (Platform.isWindows) ? 4 : 0,
                  top: (Platform.isWindows) ? 0 : 2),
              child: TextField(
                inputFormatters: (label == 'Rate:                  ')
                    ? [
                        FilteringTextInputFormatter.allow(
                          RegExp(
                              r'[.0-9\s]'), // Allow only letters, numbers, and spaces
                        ),
                      ]
                    : (label == 'Arabic Name:')
                        ? [
                            FilteringTextInputFormatter.allow(
                                RegExp(r'^[\u0600-\u06FF\s]*$')),
                          ]
                        : [
                            FilteringTextInputFormatter.allow(
                              RegExp(
                                  r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                            ),
                          ],
                autofocus: true,
                controller: controller,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                ),
                // Add your properties here
              )),
        ),
      ],
    );
  }

  _showValidationModal(context, String message) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 500,
            width: 700,
            color: Colors.grey[700],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Elixir POS',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 420,
                            width: 660,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 350,
                                width: 550,

                                // color: Colors.grey[200],
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          message,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 60),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: 40,
                                          width: 200,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [
                                                Colors.grey,
                                                Colors.black54
                                              ],
                                              stops: [0.35, 1.0],
                                            ),
                                            //borderRadius: BorderRadius.circular(8.0),
                                          ),

                                          // ),
                                          child: TextButton(
                                            onPressed: () {
                                              // TODO: Implement button logic
                                              Navigator.of(context).pop();
                                              //  Navigator.of(context).pop();
                                              // ListItemGroups(context);
                                            },
                                            child: const Text(
                                              'OK',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  late double itemDepartmentID;
  late double _selectedDepartmentID = 0.0;
  _showDiscountVoucherModal(context, String action, StateSetter setState) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return Dialog(
          child: Container(
            // height: 500,
            // width: 420,
            height: MediaQuery.of(context).size.height *
                0.87, // 50% of screen height
            width:
                MediaQuery.of(context).size.width * 0.34, // 80% of screen width
            color: Colors.grey[200],
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 30,
                      color: Colors.white,
                      child: Row(
                        children: [
                          Padding(
                              padding: EdgeInsets.only(left: 5),
                              child: Image.asset('assets/images/d1.png')),
                          const SizedBox(width: 8),
                          const Text(
                            'Discount Voucher Entry',
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      // color: const Color.fromRGBO(33, 55, 70, 1.0),
                      color: const Color(0xFF2C4C4C),
                      height: 50,
                      width: 420,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'Discount Voucher',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Category  ',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 4.0, right: 4.0, left: 25.0),
                                    child: ValueListenableBuilder<bool>(
                                      valueListenable:
                                          _isDropdownOpenCategoryNotifier,
                                      builder:
                                          (context, isDropdownOpen, child) {
                                        return Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                _isDropdownOpenCategoryNotifier
                                                        .value =
                                                    !_isDropdownOpenCategoryNotifier
                                                        .value;
                                              },
                                              child: Container(
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.04, // ~24px height on an average screen
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.24,
                                                decoration: BoxDecoration(
                                                  color:
                                                      _isDropdownOpenCategoryNotifier
                                                              .value
                                                          ? Colors.blue
                                                          : Colors
                                                              .grey.shade300,
                                                  border: Border.all(
                                                      color:
                                                          Colors.grey.shade500,
                                                      width: 1.0),
                                                ),
                                                child: Center(
                                                  child: DropdownButton<String>(
                                                    value: _selectedCategory
                                                            .isNotEmpty
                                                        ? _selectedCategory
                                                        : 'Discount', // Default value
                                                    isExpanded: true,
                                                    dropdownColor: Colors.white,
                                                    underline: SizedBox(),
                                                    items: <String>[
                                                      'Discount',

                                                      // Add more items as needed
                                                    ].map<
                                                            DropdownMenuItem<
                                                                String>>(
                                                        (String value) {
                                                      return DropdownMenuItem<
                                                          String>(
                                                        value: value,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                      .symmetric(
                                                                  vertical: 8.0,
                                                                  horizontal:
                                                                      8.0),
                                                          child: Text(value,
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      12)),
                                                        ),
                                                      );
                                                    }).toList(),
                                                    onChanged:
                                                        (String? newValue) {
                                                      setState(() {
                                                        _selectedCategory =
                                                            newValue ??
                                                                'Discount'; // Update selected item
                                                        _isDropdownOpenCategoryNotifier
                                                                .value =
                                                            false; // Close dropdown on selection
                                                      });
                                                    },
                                                    hint:
                                                        Text('Select an item'),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              right: 0,
                                              top: 0,
                                              bottom: 0,
                                              child: InkWell(
                                                onTap: () {
                                                  _isDropdownOpenCategoryNotifier
                                                          .value =
                                                      !_isDropdownOpenCategoryNotifier
                                                          .value;
                                                },
                                                child:
                                                    Icon(Icons.arrow_drop_down),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 5),
                          _buildTextFieldRow(
                            label: 'Voucher Name :',
                            controller: discountnameController,
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              const SizedBox(width: 8),
                              StatefulBuilder(builder:
                                  (BuildContext context, StateSetter setState) {
                                return Checkbox(
                                  value: isDiscountActive,
                                  onChanged: (value) {
                                    setState(() {
                                      isDiscountActive = value!;
                                    });
                                  },
                                );
                              }),
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Active',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // const SizedBox(
                    //   height: 5,
                    // ),
                    Row(
                      children: [
                        Padding(
                            padding:
                                EdgeInsets.only(top: 5, left: 20, right: 20),
                            child: Container(
                              width: MediaQuery.of(context).size.width *
                                  0.3, // 90% of screen width
                              height: MediaQuery.of(context).size.height *
                                  0.36, // 40% of screen height
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.grey), // Light gray border
                                borderRadius: BorderRadius.circular(
                                    8.0), // Optional: Rounded corners
                              ),
                              child: Column(
                                children: [
                                  // Header
                                  Container(
                                    width: double.infinity,
                                    color: Colors.grey[
                                        500], // Light gray background for header
                                    padding: EdgeInsets.all(8.0),
                                    alignment: Alignment.center,
                                    child: Text(
                                      'Settings',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Text(
                                                'Discount Type',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            Column(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 4.0,
                                                          right: 4.0,
                                                          left: 25.0),
                                                  child: ValueListenableBuilder<
                                                      bool>(
                                                    valueListenable:
                                                        _isDropdownOpenDiscountTypeNotifier,
                                                    builder: (context,
                                                        isDropdownOpen, child) {
                                                      return Stack(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              _isDropdownOpenDiscountTypeNotifier
                                                                      .value =
                                                                  !_isDropdownOpenDiscountTypeNotifier
                                                                      .value;
                                                            },
                                                            child: Container(
                                                              height: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.035, // ~24px height on an average screen
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width *
                                                                  0.14,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: _isDropdownOpenDiscountTypeNotifier
                                                                        .value
                                                                    ? Colors
                                                                        .blue
                                                                    : Colors
                                                                        .grey
                                                                        .shade300,
                                                                border: Border.all(
                                                                    color: Colors
                                                                        .grey
                                                                        .shade500,
                                                                    width: 1.0),
                                                              ),
                                                              child: Center(
                                                                child: StatefulBuilder(builder:
                                                                    (BuildContext
                                                                            context,
                                                                        StateSetter
                                                                            setState) {
                                                                  return DropdownButton<
                                                                      String>(
                                                                    value: _selectedDiscountType
                                                                            .isNotEmpty
                                                                        ? _selectedDiscountType
                                                                        : 'All', // Default value
                                                                    isExpanded:
                                                                        true,
                                                                    dropdownColor:
                                                                        Colors
                                                                            .white,
                                                                    underline:
                                                                        SizedBox(),
                                                                    items:
                                                                        <String>[
                                                                      'All',
                                                                      'Department'

                                                                      // Add more items as needed
                                                                    ].map<DropdownMenuItem<String>>((String
                                                                            value) {
                                                                      return DropdownMenuItem<
                                                                          String>(
                                                                        value:
                                                                            value,
                                                                        child:
                                                                            Padding(
                                                                          padding: const EdgeInsets.symmetric(
                                                                              vertical: 8.0,
                                                                              horizontal: 8.0),
                                                                          child: Text(
                                                                              value,
                                                                              style: TextStyle(color: Colors.black, fontSize: 10)),
                                                                        ),
                                                                      );
                                                                    }).toList(),
                                                                    onChanged:
                                                                        (String?
                                                                            newValue) {
                                                                      setState(
                                                                          () {
                                                                        _selectedDiscountType =
                                                                            newValue!; // Update selected item
                                                                        _isDropdownOpenDiscountTypeNotifier.value =
                                                                            false; // Close dropdown on selection
                                                                      });
                                                                    },
                                                                    hint: Text(
                                                                        'Select an item'),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                          ),
                                                          // Positioned(
                                                          //   right: 0,
                                                          //   top: 0,
                                                          //   bottom: 0,
                                                          //   child: InkWell(
                                                          //     onTap: () {
                                                          //       _isDropdownOpenDiscountTypeNotifier.value = !_isDropdownOpenDiscountTypeNotifier.value;
                                                          //     },
                                                          //     child: Icon(Icons.arrow_drop_down),
                                                          //   ),
                                                          // ),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: Text(
                                                'Department    ',
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            Column(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 4.0,
                                                          right: 4.0,
                                                          left: 25.0),
                                                  child: ValueListenableBuilder<
                                                      bool>(
                                                    valueListenable:
                                                        _isDropdownOpenDepartmentNotifier,
                                                    builder: (context,
                                                        isDropdownOpen, child) {
                                                      return Stack(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              _isDropdownOpenDepartmentNotifier
                                                                      .value =
                                                                  !_isDropdownOpenDepartmentNotifier
                                                                      .value;
                                                            },
                                                            child: Container(
                                                              height: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height *
                                                                  0.035, // ~24px height on an average screen
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width *
                                                                  0.14,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: _isDropdownOpenDepartmentNotifier
                                                                        .value
                                                                    ? Colors
                                                                        .blue
                                                                    : Colors
                                                                        .grey
                                                                        .shade300,
                                                                border: Border.all(
                                                                    color: Colors
                                                                        .grey
                                                                        .shade500,
                                                                    width: 1.0),
                                                              ),
                                                              child: Center(
                                                                child: StatefulBuilder(builder:
                                                                    (BuildContext
                                                                            context,
                                                                        StateSetter
                                                                            setState) {
                                                                  return DropdownButton<
                                                                      String>(
                                                                    value:
                                                                        _selectedDepartment, // Default value
                                                                    isExpanded: _selectedDiscountType ==
                                                                            'Department'
                                                                        ? true
                                                                        : false,
                                                                    // _selectedDiscountType == 'Department'?true:false,
                                                                    dropdownColor:
                                                                        Colors
                                                                            .white,
                                                                    underline:
                                                                        SizedBox(),
                                                                    items: _selectedDiscountType ==
                                                                                'Department' &&
                                                                            itemDepartmentDiscountList !=
                                                                                null
                                                                        ? itemDepartmentDiscountList.map<
                                                                            DropdownMenuItem<
                                                                                String>>((String
                                                                            value) {
                                                                            return DropdownMenuItem<String>(
                                                                              value: value,
                                                                              child: Padding(
                                                                                padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                                                                                child: Text(value, style: TextStyle(color: Colors.black, fontSize: 10)),
                                                                              ),
                                                                            );
                                                                          }).toList()
                                                                        : [],

                                                                    onChanged:
                                                                        (String?
                                                                            newValue) {
                                                                      setState(
                                                                          () {
                                                                        _selectedDepartment =
                                                                            newValue!; // Update selected item
                                                                        int selectedIndex = itemDepartmentDiscountList.indexWhere((dept) =>
                                                                            dept ==
                                                                            _selectedDepartment);
                                                                        // _selectedDepartmentID=double.parse(itemDepartmentIDDiscountList[selectedIndex]);
                                                                        _selectedDepartmentID =
                                                                            itemDepartmentIDDiscountList[selectedIndex].toDouble();

                                                                        _isDropdownOpenDepartmentNotifier.value =
                                                                            false; // Close dropdown on selection
                                                                      });
                                                                    },
                                                                    // hint: Text(
                                                                    //     'Select an item'),
                                                                  );
                                                                }),
                                                              ),
                                                            ),
                                                          ),
                                                          // Positioned(
                                                          //   right: 0,
                                                          //   top: 0,
                                                          //   bottom: 0,
                                                          //   child: InkWell(
                                                          //     onTap: () {
                                                          //       _isDropdownOpenDepartmentNotifier
                                                          //               .value =
                                                          //           !_isDropdownOpenDepartmentNotifier
                                                          //               .value;
                                                          //     },
                                                          //     child: Icon(Icons
                                                          //         .arrow_drop_down),
                                                          //   ),
                                                          // ),
                                                        ],
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Text(
                                          'Discount %          ',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                          padding: const EdgeInsets.all(14.0),
                                          child: Container(
                                            // height: 24,
                                            // width: 290,
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.035, // Example: 3% of the screen height
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.14, // Example: 75% of the screen width
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey.shade500,
                                                width: 1,
                                              ),
                                              color: Colors.white,
                                            ),
                                            child: Padding(
                                                padding: EdgeInsets.only(
                                                    left: 2,
                                                    bottom: (Platform.isWindows)
                                                        ? 4
                                                        : 0,
                                                    top: (Platform.isWindows)
                                                        ? 0
                                                        : 2),
                                                child: TextField(
                                                  autofocus: true,
                                                  controller:
                                                      discountperController,
                                                  decoration:
                                                      const InputDecoration(
                                                    border: InputBorder.none,
                                                  ),
                                                  // Add your properties here
                                                )),
                                          )),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      const SizedBox(width: 8),
                                      StatefulBuilder(builder:
                                          (BuildContext context,
                                              StateSetter setState) {
                                        return Checkbox(
                                          value: isDiscountDateActive,
                                          onChanged: (value) {
                                            setState(() {
                                              isDiscountDateActive = value!;
                                            });
                                          },
                                        );
                                      }),
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Text(
                                          'Datewise Validity',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  _buildDiscountDateFieldRow(
                                    label: 'Valid From           ',
                                    controller: fromDiscountController,
                                  ),
                                  _buildDiscountDateFieldRow(
                                    label: 'Valid To                ',
                                    controller: toDiscountController,
                                  ),
                                  // Rows can go here
                                ],
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Container(
                      width: 900,
                      child: const Divider(
                        color: Colors.black, // Optional: Customize the color
                        thickness:
                            1.0, // Optional: Specify the thickness of the line
                        height:
                            20.0, // Optional: Adjust the vertical space around the divider
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: (Platform.isWindows) ? 30 : 40,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () async {
                                //   if (groupController.text.isEmpty) {
                                //      _showValidationModal(
                                //          context, 'Group name canot left blank');
                                //    } else {
                                try {
                                  String? enteredBy = 'Cashier';

                                  DateTime currentDate = DateTime.now();
                                } catch (e) {
                                  // Default value if the file is not found or there is an error

                                  // Return a default value in case of an error
                                }

                                // Handle button 1 press
                                //     }
                              },
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Save',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                        const SizedBox(
                            width: 16.0), // Add some space between the buttons
                        Container(
                          height: (Platform.isWindows) ? 30 : 40,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () {
                                // Handle button 2 press
                                groupController.text = '';
                                _checkboxValues = [
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false
                                ];
                                Navigator.of(context).pop();
                              },
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Close',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                    top: (Platform.isWindows) ? 150 : 165,
                    left: 90,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _isDropdownOpenNotifier,
                      builder: (context, isDropdownOpen, child) {
                        if (isDropdownOpen) {
                          return Container(
                            width: 290,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: Colors.grey.shade500, width: 1.0),
                            ),
                            child: Column(
                              children: itemDepartmentList.map((value) {
                                return InkWell(
                                  onTap: () async {
                                    setState(() {
                                      _selectedItem = value;
                                      _isDropdownOpenNotifier.value = false;
                                    });

                                    // FindDepartmentID(context);
                                    try {
                                      departmentId =
                                          department[0]['ItemDeptID'];
                                    } catch (e) {
                                      // Default value if the file is not found or there is an error

                                      // Return a default value in case of an error
                                    }
                                  },
                                  child: Container(
                                    width: 290,
                                    color: _selectedItem == value
                                        ? Colors.blue
                                        : Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Text(
                                      value.toUpperCase(),
                                      style: TextStyle(
                                        color: _selectedItem == value
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDiscountDateFieldRow({
    required String label,
    TextEditingController? controller,
  }) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          height: 24,
          width: 180,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade500,
              width: 1,
            ),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 2, bottom: 3),
                  child: TextField(
                    readOnly: true,
                    autofocus: true,
                    controller: controller,
                    // textAlign: TextAlign.center, // Center aligns the text
                    style: TextStyle(
                      fontSize: 12, // Adjust the font size as needed
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                    ),
                    // readOnly: true,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  if (isDiscountDateActive) _selectDate(context, controller!);
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Icon(
                    Icons.calendar_month_outlined,
                    color: Colors.grey.shade700,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  late DateTime _selectedDate;
  Future<void> _selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    //if (picked != null && picked != _selectedDate) {
    setState(() {
      _selectedDate = picked!;

      controller.text =
          "${picked.day}/${picked.month}/${picked.year}".toString();
    });
    //}
  }

  _showAddGroupModal(context, String action, StateSetter setState) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return Dialog(
          child: Container(
            // height: 500,
            // width: 420,
            height: (Platform.isWindows)
                ? MediaQuery.of(context).size.height * 0.83
                : MediaQuery.of(context).size.height *
                    0.83, // 50% of screen height
            width:
                MediaQuery.of(context).size.width * 0.34, // 80% of screen width
            color: Colors.grey[200],
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 30,
                      color: Colors.white,
                      child: Row(
                        children: [
                          Padding(
                              padding: EdgeInsets.only(left: 5),
                              child: Image.asset('assets/images/d1.png')),
                          const SizedBox(width: 8),
                          const Text(
                            'Group Entry',
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                            onPressed: () {
                              setState(() {
                                groupController.text = '';
                                _checkboxValues = [
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false
                                ];
                                itemDepartmentList = [];
                                itemDepartmentIdList = [];
                              });
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      // color: const Color.fromRGBO(33, 55, 70, 1.0),
                      color: const Color(0xFF2C4C4C),
                      height: 50,
                      width: (Platform.isWindows)
                          ? MediaQuery.of(context).size.width * 0.34
                          : 420,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'Item Group Entry',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          _buildTextFieldRow(
                            label: 'Group Name :',
                            //controller: groupController,
                          ),
                          SizedBox(height: 5),
                          _buildTextFieldRow(
                            label: 'Arabic Name:',
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Department',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 4.0, right: 4.0, left: 4.0),
                                    child: ValueListenableBuilder<bool>(
                                      valueListenable: _isDropdownOpenNotifier,
                                      builder:
                                          (context, isDropdownOpen, child) {
                                        return Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                _isDropdownOpenNotifier.value =
                                                    !_isDropdownOpenNotifier
                                                        .value;
                                              },
                                              child: Container(
                                                // height: 25,
                                                // width: 290,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.04, // ~24px height on an average screen
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.24,
                                                decoration: BoxDecoration(
                                                  color: _isDropdownOpenNotifier
                                                          .value
                                                      ? Colors.blue
                                                      : Colors.grey.shade300,
                                                  border: Border.all(
                                                      color:
                                                          Colors.grey.shade500,
                                                      width: 1.0),
                                                ),
                                                child: Center(
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        bottom:
                                                            (Platform.isWindows)
                                                                ? 4
                                                                : 0,
                                                        left: 8),
                                                    child: TextFormField(
                                                      controller:
                                                          TextEditingController(
                                                              text: _selectedItem
                                                                  .toUpperCase()),
                                                      style: TextStyle(
                                                        color:
                                                            _isDropdownOpenNotifier
                                                                    .value
                                                                ? Colors.white
                                                                : Colors.black,
                                                        fontSize: 10,
                                                      ),
                                                      textAlign: TextAlign.left,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText:
                                                            'Select an item',
                                                        border:
                                                            InputBorder.none,
                                                      ),
                                                      onTap: () {
                                                        _isDropdownOpenNotifier
                                                                .value =
                                                            !_isDropdownOpenNotifier
                                                                .value;
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              right: 0,
                                              top: 0,
                                              bottom: 0,
                                              child: InkWell(
                                                onTap: () {
                                                  _isDropdownOpenNotifier
                                                          .value =
                                                      !_isDropdownOpenNotifier
                                                          .value;
                                                },
                                                child:
                                                    Icon(Icons.arrow_drop_down),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              // Center(
                              //   child:
                              Column(children: [
                                Text(
                                  'Group Menu Button Color',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  width: 180,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade400),
                                      right: BorderSide(
                                          color: Colors.grey.shade400),
                                      left: BorderSide(
                                          color: Colors.grey.shade400),
                                    ),
                                  ),
                                  child: Column(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                          SizedBox(width: 138),
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      // Spacer(),
                                      Row(
                                        children: [
                                          SizedBox(width: 10),
                                          Column(
                                            children: [
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Text Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Back Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                              width:
                                                  20), // Adding a small gap between widgets
                                          Container(
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: 50,
                                                  width: 90,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Container(
                                                      height: 45,
                                                      width: 85,
                                                      color: Colors
                                                          .lightBlueAccent[200],
                                                      child: Center(
                                                        child: Text(
                                                          'Group',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              ]),
                              //  ),

                              const SizedBox(height: 10),

                              Column(children: [
                                Text(
                                  'Item Menu Button Color',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  width: 180,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade400),
                                      right: BorderSide(
                                          color: Colors.grey.shade400),
                                      left: BorderSide(
                                          color: Colors.grey.shade400),
                                    ),
                                  ),
                                  child: Column(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                          SizedBox(width: 138),
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      // Spacer(),
                                      Row(
                                        children: [
                                          SizedBox(width: 10),
                                          Column(
                                            children: [
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Text Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Back Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                              width:
                                                  20), // Adding a small gap between widgets
                                          Container(
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: 50,
                                                  width: 90,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Container(
                                                      height: 45,
                                                      width: 85,
                                                      color: Colors
                                                          .pinkAccent[200],
                                                      child: Center(
                                                        child: Text(
                                                          'Item',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              ]),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Text('Print Where',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500)),
                              Container(
                                width: 180,
                                height: 260,
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom:
                                        BorderSide(color: Colors.grey.shade400),
                                    right:
                                        BorderSide(color: Colors.grey.shade400),
                                    left:
                                        BorderSide(color: Colors.grey.shade400),
                                  ),
                                ),
                                child: Column(children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 1,
                                        width: 25,
                                        color: Colors.grey.shade400,
                                      ),
                                      SizedBox(width: 128),
                                      Container(
                                        height: 1,
                                        width: 25,
                                        color: Colors.grey.shade400,
                                      ),
                                    ],
                                  ),
                                  StatefulBuilder(builder:
                                      (BuildContext context,
                                          StateSetter setState) {
                                    return CheckboxList(
                                      printers: printers,
                                      checkboxValues: _checkboxValues,
                                      onCheckboxChanged: (updatedValues) {
                                        // Do something with the updated checkbox values

                                        _checkboxValues = updatedValues;

                                        // You can store them in a variable or use them as needed
                                      },
                                    );
                                  }),
                                ]),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: 900,
                      child: const Divider(
                        color: Colors.black, // Optional: Customize the color
                        thickness:
                            1.0, // Optional: Specify the thickness of the line
                        height:
                            20.0, // Optional: Adjust the vertical space around the divider
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: (Platform.isWindows) ? 30 : 40,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () async {},
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Save',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                        const SizedBox(
                            width: 16.0), // Add some space between the buttons
                        Container(
                          height: (Platform.isWindows) ? 30 : 40,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () {
                                // Handle button 2 press
                                groupController.text = '';
                                _checkboxValues = [
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false
                                ];
                                Navigator.of(context).pop();
                              },
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Close',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                    top: (Platform.isWindows) ? 150 : 165,
                    left: 90,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _isDropdownOpenNotifier,
                      builder: (context, isDropdownOpen, child) {
                        if (isDropdownOpen) {
                          return Container(
                            width: 290,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: Colors.grey.shade500, width: 1.0),
                            ),
                            child: Column(
                              children: itemDepartmentList.map((value) {
                                return InkWell(
                                  onTap: () async {
                                    setState(() {
                                      _selectedItem = value;
                                      _isDropdownOpenNotifier.value = false;
                                    });

                                    // FindDepartmentID(context);
                                    try {
                                      departmentId =
                                          department[0]['ItemDeptID'];
                                    } catch (e) {
                                      // Default value if the file is not found or there is an error

                                      // Return a default value in case of an error
                                    }
                                  },
                                  child: Container(
                                    width: 290,
                                    color: _selectedItem == value
                                        ? Colors.blue
                                        : Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Text(
                                      value.toUpperCase(),
                                      style: TextStyle(
                                        color: _selectedItem == value
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddGroupModal1(context, String action, StateSetter setState) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return Dialog(
          child: Container(
            height: MediaQuery.of(context).size.height *
                0.83, // 50% of screen height
            width:
                MediaQuery.of(context).size.width * 0.34, // 80% of screen width
            color: Colors.grey[200],
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 30,
                      color: Colors.white,
                      child: Row(
                        children: [
                          Padding(
                              padding: EdgeInsets.only(left: 5),
                              child: Image.asset('assets/images/d1.png')),
                          const SizedBox(width: 8),
                          const Text(
                            'Group Entry',
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                            onPressed: () {
                              setState(() {
                                itemDepartmentList = [];
                                itemDepartmentIdList = [];
                              });
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      ),
                    ),
                    Container(
                      // color: const Color.fromRGBO(33, 55, 70, 1.0),
                      color: const Color(0xFF2C4C4C),
                      height: 50,
                      width: 420,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'Item Group Entry',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          _buildTextFieldRow(
                            label: 'Group Name:',
                            //controller: groupController,
                          ),
                          _buildTextFieldRow(
                            label: 'Arabic Name:',
                          ),
                          Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Department',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 4.0, right: 4.0, left: 4.0),
                                    child: ValueListenableBuilder<bool>(
                                      valueListenable: _isDropdownOpenNotifier1,
                                      builder:
                                          (context, isDropdownOpen, child) {
                                        return Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                _isDropdownOpenNotifier1.value =
                                                    !_isDropdownOpenNotifier1
                                                        .value;
                                              },
                                              child: Container(
                                                height: 25,
                                                width: 290,
                                                decoration: BoxDecoration(
                                                  color:
                                                      _isDropdownOpenNotifier1
                                                              .value
                                                          ? Colors.blue
                                                          : Colors
                                                              .grey.shade300,
                                                  border: Border.all(
                                                      color:
                                                          Colors.grey.shade500,
                                                      width: 1.0),
                                                ),
                                                child: Center(
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        bottom: 4, left: 8),
                                                    child: TextFormField(
                                                      controller:
                                                          TextEditingController(
                                                              text: _selectedItem1
                                                                  .toUpperCase()),
                                                      style: TextStyle(
                                                        color:
                                                            _isDropdownOpenNotifier1
                                                                    .value
                                                                ? Colors.white
                                                                : Colors.black,
                                                        fontSize: 12,
                                                      ),
                                                      textAlign: TextAlign.left,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText:
                                                            'Select an item',
                                                        border:
                                                            InputBorder.none,
                                                      ),
                                                      onTap: () {
                                                        _isDropdownOpenNotifier1
                                                                .value =
                                                            !_isDropdownOpenNotifier1
                                                                .value;
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              right: 0,
                                              top: 0,
                                              bottom: 0,
                                              child: InkWell(
                                                onTap: () {
                                                  _isDropdownOpenNotifier1
                                                          .value =
                                                      !_isDropdownOpenNotifier1
                                                          .value;
                                                },
                                                child:
                                                    Icon(Icons.arrow_drop_down),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              // Center(
                              //   child:
                              Column(children: [
                                Text(
                                  'Group Menu Button Color',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  width: 180,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade400),
                                      right: BorderSide(
                                          color: Colors.grey.shade400),
                                      left: BorderSide(
                                          color: Colors.grey.shade400),
                                    ),
                                  ),
                                  child: Column(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                          SizedBox(width: 138),
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      // Spacer(),
                                      Row(
                                        children: [
                                          SizedBox(width: 10),
                                          Column(
                                            children: [
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Text Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Back Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                              width:
                                                  20), // Adding a small gap between widgets
                                          Container(
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: 50,
                                                  width: 90,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Container(
                                                      height: 45,
                                                      width: 85,
                                                      color: Colors
                                                          .lightBlueAccent[200],
                                                      child: Center(
                                                        child: Text(
                                                          'Group',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              ]),
                              //  ),

                              const SizedBox(height: 10),

                              Column(children: [
                                Text(
                                  'Item Menu Button Color',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  width: 180,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                          color: Colors.grey.shade400),
                                      right: BorderSide(
                                          color: Colors.grey.shade400),
                                      left: BorderSide(
                                          color: Colors.grey.shade400),
                                    ),
                                  ),
                                  child: Column(
                                    // crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                          SizedBox(width: 138),
                                          Container(
                                            height: 1,
                                            width: 20,
                                            color: Colors.grey.shade400,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      // Spacer(),
                                      Row(
                                        children: [
                                          SizedBox(width: 10),
                                          Column(
                                            children: [
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Text Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(height: 15),
                                              InkWell(
                                                onTap: () {},
                                                child: const Text(
                                                  'Back Color',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(
                                              width:
                                                  20), // Adding a small gap between widgets
                                          Container(
                                            child: Column(
                                              children: [
                                                Container(
                                                  height: 50,
                                                  width: 90,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Container(
                                                      height: 45,
                                                      width: 85,
                                                      color: Colors
                                                          .pinkAccent[200],
                                                      child: Center(
                                                        child: Text(
                                                          'Item',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              ]),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Text('Print Where',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500)),
                              Container(
                                width: 180,
                                height: 230,
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom:
                                        BorderSide(color: Colors.grey.shade400),
                                    right:
                                        BorderSide(color: Colors.grey.shade400),
                                    left:
                                        BorderSide(color: Colors.grey.shade400),
                                  ),
                                ),
                                child: Column(children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 1,
                                        width: 25,
                                        color: Colors.grey.shade400,
                                      ),
                                      SizedBox(width: 128),
                                      Container(
                                        height: 1,
                                        width: 25,
                                        color: Colors.grey.shade400,
                                      ),
                                    ],
                                  ),
                                  CheckboxList(
                                    printers: printers,
                                    checkboxValues: _checkboxValues,
                                    onCheckboxChanged: (updatedValues) {
                                      // Do something with the updated checkbox values

                                      _checkboxValues = updatedValues;

                                      // You can store them in a variable or use them as needed
                                    },
                                  ),
                                ]),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Container(
                      width: 900,
                      child: const Divider(
                        color: Colors.black, // Optional: Customize the color
                        thickness:
                            1.0, // Optional: Specify the thickness of the line
                        height:
                            20.0, // Optional: Adjust the vertical space around the divider
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 30,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () async {},
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Save',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                        const SizedBox(
                            width: 16.0), // Add some space between the buttons
                        Container(
                          height: 30,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () {
                                // Handle button 2 press
                                groupController.text = '';
                                _checkboxValues = [
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false
                                ];
                                Navigator.of(context).pop();
                              },
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Close',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                    top: 150,
                    left: 90,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _isDropdownOpenNotifier1,
                      builder: (context, isDropdownOpen, child) {
                        if (isDropdownOpen) {
                          return Container(
                            width: 290,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: Colors.grey.shade500, width: 1.0),
                            ),
                            child: Column(
                              children: itemDepartmentList.map((value) {
                                return InkWell(
                                  onTap: () async {
                                    setState(() {
                                      _selectedItem1 = value;
                                      _isDropdownOpenNotifier1.value = false;
                                    });
                                    // FindDepartmentID(context);
                                    try {} catch (e) {
                                      // Default value if the file is not found or there is an error

                                      // Return a default value in case of an error
                                    }
                                  },
                                  child: Container(
                                    width: 290,
                                    color: _selectedItem1 == value
                                        ? Colors.blue
                                        : Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Text(
                                      value.toUpperCase(),
                                      style: TextStyle(
                                        color: _selectedItem1 == value
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddOnlineProviderModal(context, String action) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) {
        return Dialog(
          child: Container(
            height: 250,
            width: 420,
            color: Colors.grey[200],
            child: Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: 30,
                      color: Colors.white,
                      child: Row(
                        children: [
                          Padding(
                              padding: EdgeInsets.only(left: 5),
                              child: Image.asset('assets/images/d1.png')),
                          const SizedBox(width: 8),
                          const Text(
                            'Online Provider',
                            style: TextStyle(color: Colors.black, fontSize: 12),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                            onPressed: () {
                              onlineProviderController.text = '';
                              rateController.text = '';
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        children: [
                          _buildTextFieldRow(
                            label: 'Provider Name:',
                            controller: onlineProviderController,
                          ),
                          _buildTextFieldRow(
                            label: 'Rate:                  ',
                            controller: rateController,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Container(
                      width: 900,
                      child: const Divider(
                        color: Colors.black, // Optional: Customize the color
                        thickness:
                            1.0, // Optional: Specify the thickness of the line
                        height:
                            20.0, // Optional: Adjust the vertical space around the divider
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: (Platform.isWindows) ? 30 : 40,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () async {
                                if (onlineProviderController.text.isEmpty) {
                                  showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (BuildContext context) {
                                      return Dialog(
                                        child: Container(
                                          height: 500,
                                          width: 700,
                                          color: Colors.grey[700],
                                          child: Column(
                                            // crossAxisAlignment: CrossAxisAlignment.stretch,
                                            // mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(16.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .stretch,
                                                  children: [
                                                    const Center(
                                                      child: Text(
                                                        'Elixir POS',
                                                        style: TextStyle(
                                                            fontSize: 14.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color:
                                                                Colors.white),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                        height: 10.0),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Container(
                                                          height: 420,
                                                          width: 660,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        40),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Container(
                                                              height: 350,
                                                              width: 550,

                                                              // color: Colors.grey[200],
                                                              decoration:
                                                                  BoxDecoration(
                                                                border:
                                                                    Border.all(
                                                                  color: Colors
                                                                      .grey,
                                                                  width: 2.0,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            40),
                                                              ),
                                                              child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  const SizedBox(
                                                                      height:
                                                                          10),
                                                                  const Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Text(
                                                                        'Provider name canot left blank',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              Colors.black,
                                                                          fontSize:
                                                                              18,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                  const SizedBox(
                                                                      height:
                                                                          60),
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Container(
                                                                        height:
                                                                            40,
                                                                        width:
                                                                            200,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          gradient:
                                                                              LinearGradient(
                                                                            begin:
                                                                                Alignment.topCenter,
                                                                            end:
                                                                                Alignment.bottomCenter,
                                                                            colors: [
                                                                              Colors.grey,
                                                                              Colors.black54
                                                                            ],
                                                                            stops: [
                                                                              0.35,
                                                                              1.0
                                                                            ],
                                                                          ),
                                                                          //borderRadius: BorderRadius.circular(8.0),
                                                                        ),

                                                                        // ),
                                                                        child:
                                                                            TextButton(
                                                                          onPressed:
                                                                              () {
                                                                            // TODO: Implement button logic
                                                                            Navigator.of(context).pop();
                                                                            Navigator.of(context).pop();
                                                                            // ListItemGroups(context);
                                                                          },
                                                                          child:
                                                                              const Text(
                                                                            'OK',
                                                                            style:
                                                                                TextStyle(
                                                                              color: Colors.white,
                                                                              fontSize: 14,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(
                                                        height: 10.0),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                } else {
                                  try {
                                    String? enteredBy = 'Cashier';

                                    DateTime currentDate = DateTime.now();
                                  } catch (e) {
                                    // Default value if the file is not found or there is an error

                                    // Return a default value in case of an error
                                  }

                                  // Handle button 1 press
                                }
                              },
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Save',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                        const SizedBox(
                            width: 16.0), // Add some space between the buttons
                        Container(
                          height: (Platform.isWindows) ? 30 : 40,
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.0,
                            ),
                            color: Colors.grey[300],
                          ),
                          child: TextButton(
                              onPressed: () {
                                // Handle button 2 press
                                groupController.text = '';
                                _checkboxValues = [
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false,
                                  false
                                ];
                                Navigator.of(context).pop();
                              },
                              child: Row(children: [
                                Padding(
                                  padding: const EdgeInsets.all(1.0),
                                  child: Image.asset(
                                    'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                    // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                    // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                    padding: const EdgeInsets.all(1.0),
                                    child: const Text('Close',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400))),
                              ])),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                    top: (Platform.isWindows) ? 150 : 165,
                    left: 90,
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _isDropdownOpenNotifier,
                      builder: (context, isDropdownOpen, child) {
                        if (isDropdownOpen) {
                          return Container(
                            width: 290,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: Colors.grey.shade500, width: 1.0),
                            ),
                            child: Column(
                              children: itemDepartmentList.map((value) {
                                return InkWell(
                                  onTap: () async {
                                    setState(() {
                                      _selectedItem = value;
                                      _isDropdownOpenNotifier.value = false;
                                    });
                                    // FindDepartmentID(context);
                                    try {} catch (e) {
                                      // Default value if the file is not found or there is an error

                                      // Return a default value in case of an error
                                    }
                                  },
                                  child: Container(
                                    width: 290,
                                    color: _selectedItem == value
                                        ? Colors.blue
                                        : Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Text(
                                      value.toUpperCase(),
                                      style: TextStyle(
                                        color: _selectedItem == value
                                            ? Colors.white
                                            : Colors.black,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddRawMaterialModal(context, String action) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 420,
            width: 480,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Raw Material Entry',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  color: const Color.fromRGBO(33, 55, 70, 1.0),
                  height: 50,
                  width: 480,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Raw Material Entry',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                StatefulBuilder(
                    builder: (BuildContext context, StateSetter setState) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Raw Material Group',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 20,
                                width: 250,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  // borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _selectedRawMaterialGroupItem,
                                    hint: const Text('Select an item'),
                                    onChanged: (newValue) async {
                                      setState(() {
                                        _selectedRawMaterialGroupItem =
                                            newValue!;
                                      });
                                    },
                                    items: RawMaterialGroupList.cast<String>()
                                        .map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              color: Colors.grey[400],
                              width: 28,
                              height: 25,
                              child: Center(
                                child: IconButton(
                                  onPressed: () {
                                    _showAddRawMaterialGroupModal(
                                        context, 'Add');
                                  },
                                  icon: const Icon(Icons.add_circle,
                                      color: Colors.green, size: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Raw Material Name   ',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              height: 20,
                              width: 290,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: TextField(
                                controller: rawMaterialNameController,
                                autofocus: true,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  // hintText: 'Department',
                                ),
                                // Add your properties here
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Unit                          ',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 20,
                                width: 140,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  // borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _selectedUintItem,
                                    hint: const Text('Select an item'),
                                    onChanged: (newValue) async {
                                      setState(() {
                                        _selectedUintItem = newValue!;
                                      });
                                    },
                                    items: unitList
                                        .cast<String>()
                                        .map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              color: Colors.grey[400],
                              width: 28,
                              height: 25,
                              child: Center(
                                child: IconButton(
                                  onPressed: () {
                                    _showAddUnitModal(context, 'Add');
                                  },
                                  icon: const Icon(Icons.add_circle,
                                      color: Colors.green, size: 12),
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Tax %:',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              height: 20,
                              width: 70,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: TextFormField(
                                  //  controller: taxPercentageController,
                                  // Add your properties here
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Purchase Rate             ',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              height: 20,
                              width: 140,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: TextFormField(
                                controller: purchaseRateController,
                                // Add your properties here
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(
                  height: 25,
                ),
                Container(
                  width: 900,
                  child: const Divider(
                    color: Colors.black, // Optional: Customize the color
                    thickness:
                        1.0, // Optional: Specify the thickness of the line
                    height:
                        20.0, // Optional: Adjust the vertical space around the divider
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 30,
                      width: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton.icon(
                        onPressed: () async {
                          String? enteredBy = '';
                          try {} catch (e) {
                            // Default value if the file is not found or there is an errorshowErrorDialogModal(

                            // Return a default value in case of an error
                          }

                          // Handle button 1 press
                        },
                        icon: Icon(
                          Icons.save,
                          color: Colors.grey[800],
                        ),
                        label: Text('Save',
                            style: TextStyle(color: Colors.grey[800])),
                      ),
                    ),
                    const SizedBox(
                        width: 16.0), // Add some space between the buttons
                    Container(
                      height: 30,
                      width: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton.icon(
                        onPressed: () {
                          // Handle button 2 press
                        },
                        icon: const Icon(Icons.close, color: Colors.grey),
                        label: const Text('Close',
                            style: TextStyle(color: Colors.grey)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showAddUserModal(context, String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 520,
            width: 550,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'User Entry',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  color: const Color.fromRGBO(33, 55, 70, 1.0),
                  height: 50,
                  width: 550,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'User Entry',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'User Code:            ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding:
                                    EdgeInsets.only(left: 2.0, bottom: 3.0),
                                child: TextFormField(
                                  //controller: userCodeController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    // hintText: 'Department',
                                  ),
                                  // Add your properties here
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatefulBuilder(builder:
                              (BuildContext context, StateSetter setState) {
                            return Checkbox(
                              value: isAdmin,
                              onChanged: (bool? value) {
                                setState(() {
                                  isAdmin = value!;
                                });
                              },
                            );
                          }),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Admin',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'User Name:           ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              // width: 300,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: EdgeInsets.only(left: 2, bottom: 3),
                                child: TextFormField(
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(
                                          r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                    ),
                                  ],
                                  // controller: userNameController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    // hintText: 'Department',
                                  ),
                                  // Add your properties here
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Password:              ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Container(
                            height: 25,
                            width: 130,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                              color: Colors.white,
                            ),
                            child: Padding(
                                padding:
                                    EdgeInsets.only(left: 2.0, bottom: 3.0),
                                child: TextFormField(
                                  obscureText: true,
                                  controller: userPasswordController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    // hintText: 'Department',
                                  ),
                                  // Add your properties here
                                )),
                          ),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              ' Re-Enter Password:     ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Container(
                            height: 25,
                            width: 130,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey,
                                width: 1.5,
                              ),
                              color: Colors.white,
                            ),
                            child: Padding(
                                padding:
                                    EdgeInsets.only(left: 2.0, bottom: 3.0),
                                child: TextFormField(
                                  obscureText: true,
                                  // controller: userRePasswordController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    // hintText: 'Department',
                                  ),
                                  // Add your properties here
                                )),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Contact Number:  ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 300,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                  padding:
                                      EdgeInsets.only(left: 2.0, bottom: 3.0),
                                  child: TextFormField(
                                    //   controller: userPhoneController,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly
                                    ],
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      // hintText: 'Department',
                                    ),

                                    // Add your properties here
                                  )),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Remarks:               ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 300,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                  padding:
                                      EdgeInsets.only(left: 2.0, bottom: 3.0),
                                  child: TextFormField(
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(
                                            r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                      ),
                                    ],
                                    // controller: userRemarksController,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      // hintText: 'Department',
                                    ),
                                    // Add your properties here
                                  )),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Designation:       ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          StatefulBuilder(builder:
                              (BuildContext context, StateSetter setState) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 25,
                                width: 300,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  // borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _selectedDesignation,
                                    hint: const Text('Select an item'),
                                    onChanged: (newValue) async {
                                      setState(() {
                                        _selectedDesignation = newValue!;
                                      });
                                    },
                                    items: <String>[
                                      'Cashier',
                                      'Driver',
                                      'Waiter'
                                      // 'admin'
                                    ].map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 12.0,
                                                fontWeight: FontWeight.w500)),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Status:                 ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          StatefulBuilder(builder:
                              (BuildContext context, StateSetter setState) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 25,
                                width: 300,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  // borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _selectedStatus,
                                    hint: const Text('Select an item'),
                                    onChanged: (newValue) async {
                                      setState(() {
                                        _selectedStatus = newValue!;

                                        if (_selectedStatus == 'Active') {}
                                      });
                                    },
                                    items: <String>['Active', 'Disable']
                                        .map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 12.0,
                                                fontWeight: FontWeight.w500)),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 75,
                ),
                Container(
                  width: 900,
                  child: const Divider(
                    color: Colors.black, // Optional: Customize the color
                    thickness:
                        1.0, // Optional: Specify the thickness of the line
                    height:
                        20.0, // Optional: Adjust the vertical space around the divider
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () async {
                            String? enteredBy = '';

                            DateTime currentDate = DateTime.now();
                            var cashierDesignationId;
                            var createDesignation;

                            // Handle button 1 press
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Save',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                    const SizedBox(
                        width: 16.0), // Add some space between the buttons
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () {
                            // Handle button 2 press

                            Navigator.of(context).pop();
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Close',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  final GlobalKey<FormState> _formValidationKey = GlobalKey<FormState>();

  _showDeliveryAreaModal(context, String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 420,
            width: 400,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Delivery Area',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        areaNameController.text = '';
                        deliveryCostController.text = '';
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  color: Color(0xFF2F4F4F),
                  height: 50,
                  width: 400,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Delivery Area',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Form(
                    key: _formValidationKey,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Area Name:    ',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 25,
                                width: 150,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.blue,
                                    width: 1.5,
                                  ),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                    padding:
                                        EdgeInsets.only(bottom: 8, left: 4),
                                    child: TextFormField(
                                      controller: areaNameController,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12.0,
                                          fontWeight: FontWeight.w500),
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        // hintText: 'Department',
                                      ),
                                      // Add your properties here
                                    )),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Delivery Cost:',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 25,
                                width: 150,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1.5,
                                  ),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                    padding:
                                        EdgeInsets.only(bottom: 8, left: 4),
                                    child: TextFormField(
                                      controller: deliveryCostController,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12.0,
                                          fontWeight: FontWeight.w500),
                                      //readOnly: true,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        // hintText: 'Department',
                                      ),
                                      // Add your properties here
                                    )),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                'Outlet:           ',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 25,
                                width: 150,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1.5,
                                  ),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                    padding:
                                        EdgeInsets.only(bottom: 8, left: 4),
                                    child: TextFormField(
                                      controller: outletController,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12.0,
                                          fontWeight: FontWeight.w500),
                                      readOnly: true,
                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        // hintText: 'Department',
                                      ),
                                      // Add your properties here
                                    )),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 75,
                ),
                Container(
                  width: 900,
                  child: const Divider(
                    color: Colors.black, // Optional: Customize the color
                    thickness:
                        1.0, // Optional: Specify the thickness of the line
                    height:
                        20.0, // Optional: Adjust the vertical space around the divider
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 30,
                      width: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                        onPressed: () async {
                          String? enteredBy = '';

                          DateTime currentDate = DateTime.now();

                          // Handle button 1 press
                        },
                        child: Text('Save',
                            style: TextStyle(color: Colors.grey[800])),
                      ),
                    ),
                    const SizedBox(
                        width: 16.0), // Add some space between the buttons
                    Container(
                      height: 30,
                      width: 90,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.black,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton.icon(
                        onPressed: () {
                          // Handle button 2 press
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(Icons.close, color: Colors.grey),
                        label: const Text('Close',
                            style: TextStyle(color: Colors.grey)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showTableLocationModal(context, String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 340,
            width: 350,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Table Location Entry',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        tableLocationController.text = '';
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  color: Color(0xFF2F4F4F),
                  height: 50,
                  width: 400,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Table Locations',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Location:      ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                  padding: EdgeInsets.only(bottom: 8, left: 4),
                                  child: TextFormField(
                                    controller: tableLocationController,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(
                                            r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                      ),
                                    ],
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w500),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      // hintText: 'Department',
                                    ),
                                    // Add your properties here
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Rate Type:    ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          StatefulBuilder(builder:
                              (BuildContext context, StateSetter setState) {
                            return Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _selectedRate,
                                  hint: const Text('Select an item'),
                                  onChanged: (newValue) {
                                    setState(() {
                                      _selectedRate = newValue!;
                                    });
                                  },
                                  items: <String>['Normal Rate', 'Special Rate']
                                      .map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(
                                        value,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  width: 900,
                  child: const Divider(
                    color: Colors.black, // Optional: Customize the color
                    thickness:
                        1.0, // Optional: Specify the thickness of the line
                    height:
                        20.0, // Optional: Adjust the vertical space around the divider
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () async {
                            //String? enteredBy = '';
                            DateTime currentDate = DateTime.now();

                            //Navigator.of(context).pop();

                            // Handle button 1 press
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Save',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                    const SizedBox(
                        width: 16.0), // Add some space between the buttons
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () {
                            // Handle button 2 press

                            Navigator.of(context).pop();
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Close',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showTablesModal(context, String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 420,
            width: 400,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Table Entry',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        tableNameController.text = '';
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  color: Color(0xFF2F4F4F),
                  height: 50,
                  width: 400,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Table Entry',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Table Name/No:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                  padding: EdgeInsets.only(bottom: 8, left: 4),
                                  child: TextFormField(
                                    controller: tableNameController,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(
                                            r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                      ),
                                    ],
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w500),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      // hintText: 'Department',
                                    ),
                                    // Add your properties here
                                  )),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Outlet:                ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                  padding: EdgeInsets.only(bottom: 8, left: 4),
                                  child: TextFormField(
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(
                                            r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                      ),
                                    ],
                                    controller: tableOutletController,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w500),
                                    readOnly: true,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      // hintText: 'Department',
                                    ),
                                    // Add your properties here
                                  )),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Location:         ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          StatefulBuilder(builder:
                              (BuildContext context, StateSetter setState) {
                            return Expanded(
                                child: Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                // borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Padding(
                                  padding: EdgeInsets.only(left: 2),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _selectedItem,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12.0,
                                          fontWeight: FontWeight
                                              .w500), // Set the style for the selected item
                                      hint: const Text('Select an item'),
                                      onChanged: (newValue) async {
                                        setState(() {
                                          _selectedItem = newValue!;
                                        });
                                      },
                                      items: TableLocationsList.cast<String>()
                                          .map((String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                    ),
                                  )),
                            ));
                          }),
                        ],
                      ),
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          StatefulBuilder(builder:
                              (BuildContext context, StateSetter setState) {
                            return Checkbox(
                              value: isActive,
                              onChanged: (value) {
                                setState(() {
                                  isActive = value!;
                                });
                              },
                            );
                          }),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Active',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 75,
                ),
                Container(
                  width: 900,
                  child: const Divider(
                    color: Colors.black, // Optional: Customize the color
                    thickness:
                        1.0, // Optional: Specify the thickness of the line
                    height:
                        20.0, // Optional: Adjust the vertical space around the divider
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () async {
                            String? enteredBy = '';

                            DateTime currentDate = DateTime.now();

                            // Handle button 1 press
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Save',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                    const SizedBox(
                        width: 16.0), // Add some space between the buttons
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () {
                            // Handle button 2 press

                            Navigator.of(context).pop();
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Close',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  _showPaymentModeModal(context, String action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 240,
            width: 350,
            color: Colors.grey[200],
            child: Column(
              children: [
                AppBar(
                  title: const Text(
                    'Payment mode/Card Type Entry',
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                  toolbarHeight: 25,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 14,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        tableLocationController.text = '';
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                Container(
                  color: Color(0xFF2F4F4F),
                  height: 50,
                  width: 400,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Payment mode/Card Type Entry',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Payment Mode/Card Type:',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 25,
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 1.5,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                  padding: EdgeInsets.only(bottom: 4, left: 4),
                                  child: TextFormField(
                                    controller: paymentModeController,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.allow(
                                        RegExp(
                                            r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                      ),
                                    ],
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w500),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      // hintText: 'Department',
                                    ),
                                    // Add your properties here
                                  )),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Container(
                  width: 900,
                  child: const Divider(
                    color: Colors.black, // Optional: Customize the color
                    thickness:
                        1.0, // Optional: Specify the thickness of the line
                    height:
                        20.0, // Optional: Adjust the vertical space around the divider
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () async {
                            //String? enteredBy = '';

                            String? enteredBy = '';

                            DateTime currentDate = DateTime.now();
                            String formattedDate =
                                currentDate.toIso8601String();

                            try {} catch (e) {
                              // Default value if the file is not found or there is an error

                              // Return a default value in case of an error
                            }
                            //Navigator.of(context).pop();

                            // Handle button 1 press
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/save1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Save',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                    const SizedBox(
                        width: 16.0), // Add some space between the buttons
                    Container(
                      height: (Platform.isWindows) ? 30 : 40,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                        color: Colors.grey[300],
                      ),
                      child: TextButton(
                          onPressed: () {
                            // Handle button 2 press

                            Navigator.of(context).pop();
                          },
                          child: Row(children: [
                            Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: Image.asset(
                                'assets/images/close1.png', // Replace 'fastfood_icon.png' with your actual image asset path.
                                // width: 30.0, // Set the width to match the icon size (adjust this value as needed).
                                // height: 30.0, // Set the height to match the icon size (adjust this value as needed).
                              ),
                            ),
                            Spacer(),
                            Padding(
                                padding: const EdgeInsets.all(1.0),
                                child: const Text('Close',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400))),
                          ])),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // List<DataRow> _buildRows(List<Map<String, dynamic>> data) {
  //   return data.map((row) {
  //     return DataRow(cells: [
  //    //   DataCell(Text(row['Online_Provider_ID'].toString())),
  //       DataCell(Text('')),
  //       DataCell(Text(row['Online_Provider_Name'] ?? '')),
  //       DataCell(Text('')),
  //     //  DataCell(Text(row['price'].toString())),
  //     ]);
  //   }).toList();
  // }
  Future<double?> _showAddOnlineProviderRateModal(
    context,
    int id,
    bool extraOption, {
    String? optionName, // optional parameter
  }) {
    return showDialog<double>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: (Platform.isWindows)
                ? 150
                : MediaQuery.sizeOf(context).height * 0.25,
            width: 380,
            color: Colors.grey[200],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  toolbarHeight: 25,
                  elevation: 0,
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  title: Row(
                    //crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          'Elixir POS',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Spacer(),
                      Container(
                          width: 20,
                          //padding: const EdgeInsets.only(right:2.0),
                          child: IconButton(
                            onPressed: () {
                              // departmentController.text = '';
                              onlineProviderRateController.text = '';
                              Navigator.of(context).pop();
                            },
                            icon: Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.black,
                            ),
                          )),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Enter Rate',
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // const SizedBox(height: 4.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows)
                                ? 22
                                : MediaQuery.sizeOf(context).height * 0.04,
                            width: 63,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              border: Border.all(
                                color: Colors.blue,
                                width: 2.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () async {
                                // TODO: Implement button logic
                                // onlineProviderRates.add({'Online_Provider_id':id});
                                // onlineProviderRates.add({'rate':onlineProviderRateController.text});

                                print(
                                    "online provider issssssssssssssssssssssssssssssssssss$onlineProviderRates");

                                // onlineProviderRates[0]['Online_Provider_id']=id;
                                // onlineProviderRates[0]['rate']=onlineProviderRateController.text;
                                //  updatedOnlineProviderPrice = double.tryParse(onlineProviderRateController.text);
                                //  print("updated   valueeeeeeeeeeeeeeeeeeeeeeeee$updatedOnlineProviderPrice");
                                // // Navigator.of(context).pop(); // Return new rate
                                //  Navigator.of(context).pop(updatedOnlineProviderPrice);
                                final rateText =
                                    onlineProviderRateController.text;
                                final updatedValue = double.tryParse(rateText);
                                print(
                                    "updated   valueeeeeeeeeeeeeeeeeeeeeeeee$updatedValue");
                                Navigator.of(context)
                                    .pop(updatedValue); // Return directly
                              },
                              child: const Text(
                                'OK',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (Platform.isWindows)
                                ? 22
                                : MediaQuery.sizeOf(context).height * 0.04,
                            width: 63,
                            // color: Colors.grey[200],
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              border: Border.all(
                                color: Colors.black38,
                                width: 1.0,
                              ),
                            ),
                            child: TextButton(
                              onPressed: () {
                                // TODO: Implement button logic
                                onlineProviderRateController.text = '';
                                Navigator.of(context).pop();
                              },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Center(
                        child: Container(
                          height: 25,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 1.0,
                            ),
                          ),
                          child: Form(
                            key: _onlineProviderRateFormKey,
                            child: Padding(
                                padding: EdgeInsets.only(
                                    bottom: (Platform.isWindows) ? 8.0 : 2.0,
                                    left: 5),
                                child: TextFormField(
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(
                                          r'[0-9\s]'), // Allow only letters, numbers, and spaces
                                    ),
                                  ],
                                  onEditingComplete: () async {},
                                  autofocus: true,
                                  controller: onlineProviderRateController,
                                  style: TextStyle(
                                    fontSize: 12, // Customize the font size
                                    color: Colors
                                        .black, // Customize the text color
                                    fontWeight: FontWeight
                                        .w500, // Customize the font weight
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                  ),
                                )),
                          ),
                        ),
                      ),

                      //const SizedBox(height: 15.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> onlineProviderRates = [];
  var updatedOnlineProviderPrice;
  List<DataRow> _buildRows(
      BuildContext context, List<Map<String, dynamic>> data) {
    return data.asMap().entries.map((entry) {
      int index = entry.key;
      Map<String, dynamic> row = entry.value;

      final hasData = row['Online_Provider_Name'] != null &&
          row['Online_Provider_Name'].toString().trim().isNotEmpty;

      return DataRow(
        color: MaterialStateProperty.resolveWith<Color?>(
          (Set<MaterialState> states) {
            return hasData ? Colors.white : Colors.grey[300];
          },
        ),
        cells: [
          DataCell(Container(
            width: MediaQuery.of(context).size.width * 0.25,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Colors.grey,
                  width: 1.0,
                ),
              ),
            ),
            height: 20,
            child: Text(row['Online_Provider_Name'] ?? ''),
          )),
          DataCell(
            InkWell(
                onTap: () async {
                  final updatedPrice = await _showAddOnlineProviderRateModal(
                      context, row['Online_Provider_ID'], false);
                  if (updatedPrice != null) {
                    setState(() {
                      data[index]['price'] = updatedPrice;
                    });
                  }
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.25,
                  decoration: const BoxDecoration(
                    border: Border(
                      right: BorderSide(
                        color: Colors.grey,
                        width: 1.0,
                      ),
                    ),
                  ),
                  height: 20,
                  child: Text(data[index]['price']?.toString() ?? ''),
                )),
          ),
          // DataCell(
          //   InkWell(
          //     onTap: () async {
          //       final updatedPrice = await _showAddOnlineProviderRateModal(
          //           context, row['Online_Provider_ID']);
          //       if (updatedPrice != null) {
          //         setState(() {
          //           data[index]['price'] = updatedPrice;
          //         });
          //       }
          //     },
          //     child: SizedBox(
          //       height: 20,
          //       child: Align(
          //         alignment: Alignment.centerLeft,
          //         child: Text(data[index]['price']?.toString() ?? ''),
          //       ),
          //     ),
          //   ),
          // ),
          if (selectedExtraOptions.isNotEmpty)
            ...selectedExtraOptions.map((optionName) {
              return DataCell(InkWell(
                  onTap: () async {
                    print(
                        "stand alone isssssssssssssssssssssssssssssss$standAlone");
                    final updatedExtraOptionPrice =
                        await _showAddOnlineProviderRateModal(
                            context, row['Online_Provider_ID'], true,
                            optionName: optionName);
                    if (updatedExtraOptionPrice != null) {
                      setState(() {
                        data[index]["extra_options"][optionName] =
                            updatedExtraOptionPrice;
                      });
                    }
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.25,
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: Colors.grey,
                          width: 1.0,
                        ),
                      ),
                    ),
                    height: 20,
                    child: Text(
                        data[index]["extra_options"][optionName]?.toString() ??
                            ''),
                  )));
            }).toList(),
        ],
      );
    }).toList();
  }

  // List<DataRow> _buildRows(
  //     BuildContext context, List<Map<String, dynamic>> data) {
  //   return data.map((row) {
  //     final hasData = row['Online_Provider_Name'] != null &&
  //         row['Online_Provider_Name'].toString().trim().isNotEmpty;
  //
  //     return DataRow(
  //       color: MaterialStateProperty.resolveWith<Color?>(
  //         (Set<MaterialState> states) {
  //           return hasData
  //               ? Colors.white
  //               : Colors.grey[300]; // Background color
  //         },
  //       ),
  //       cells: [
  //         DataCell(Container(
  //           width: MediaQuery.of(context).size.width * 0.25,
  //           decoration: const BoxDecoration(
  //             border: Border(
  //               right: BorderSide(
  //                 color: Colors.grey,
  //                 width: 1.0,
  //               ),
  //             ),
  //           ),
  //           padding: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
  //           height: 20,
  //           child: Text(row['Online_Provider_Name'] ?? ''),
  //         )),
  //         DataCell(
  //           InkWell(
  //             onTap: () async {
  //               print("fgyfyf");
  //               final updatedPrice = await _showAddOnlineProviderRateModal(
  //                   context, row['Online_Provider_ID']);
  //               print("Updated price: $updatedPrice");
  //
  //               if (updatedPrice != null) {
  //                 setState(() {
  //                   int index = data.indexOf(row);
  //                   if (index != -1) {
  //                     // Replace the row with a mutable copy
  //                     final updatedRow = Map<String, dynamic>.from(row);
  //                     updatedRow['price'] = updatedPrice;
  //                     data[index] = updatedRow;
  //                   }
  //                 });
  //               }
  //             },
  //             child: SizedBox(
  //               height: 20,
  //               child: Align(
  //                 alignment: Alignment.centerLeft,
  //                 child: StatefulBuilder(
  //                     builder: (BuildContext context, StateSetter setState) {
  //                   return Text(row['price']?.toString() ?? '');
  //                 }),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     );
  //   }).toList();
  // }
  List<String> selectedExtraOptions = [];
  var providers;

  _showAddItemModal(context, String action, StateSetter setState) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Stack(
            children: [
              Container(
                height: (Platform.isWindows)
                    ? MediaQuery.sizeOf(context).height * 0.7
                    : MediaQuery.sizeOf(context).height * 0.87,
                width: (Platform.isWindows)
                    ? MediaQuery.sizeOf(context).width * 0.63
                    : MediaQuery.sizeOf(context).width * 0.77,
                color: Colors.grey[100],
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.stretch,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    AppBar(
                      title: const Text(
                        'Item Entry',
                        style: TextStyle(color: Colors.black, fontSize: 12),
                      ),
                      toolbarHeight: 30,
                      backgroundColor: Colors.white,
                      automaticallyImplyLeading: false,
                      actions: [
                        TextButton(
                          child: Image.asset('assets/images/cl.png'),
                          onPressed: () async {
                            //  Navigator.of(context).pop();

                            itemNameController.text = '';
                            itemCostPriceController.text = '';
                            itemCodeController.text = '';
                            normalSalePriceController.text = '';
                            activeCheckboxValue = false;
                            supervisorCheckboxValue = false;
                            _selectedRows2.clear();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      DetailsScreen(action: 'Items')),
                            );
                          },
                        ),
                      ],
                    ),
                    Column(
                      //mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height * 0.028,
                          decoration: BoxDecoration(
                              // border: Border(
                              //   bottom: BorderSide(color: Colors.grey.shade400),
                              // ),
                              ),
                          child: Container(
                            color: Colors.white,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 8.0, top: 4.0),
                                  child: Container(
                                    width: 40,
                                    decoration: BoxDecoration(
                                      border: Border(
                                        left: BorderSide(
                                            color: Colors.grey.shade400),
                                        right: BorderSide(
                                            color: Colors.grey.shade400),
                                        top: BorderSide(
                                            color: Colors.grey.shade400),
                                        bottom: BorderSide(
                                            color: Colors.grey.shade400),
                                      ),
                                    ),
                                    child: Center(
                                        child: const Text(
                                      'Item',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Colors.blue,
                                      ),
                                    )),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Container(
                            width: MediaQuery.of(context).size.width,
                            height: (Platform.isWindows)
                                ? MediaQuery.of(context).size.height * 0.07
                                : MediaQuery.of(context).size.height * 0.13,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(0),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Column(
                                    children: [
                                      TextButton(
                                        child:
                                            Image.asset('assets/images/d2.png'),
                                        onPressed: () {},
                                      ),
                                      const Text("New"),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      TextButton(
                                        child: Image.asset(
                                            'assets/images/save3.png'),
                                        onPressed: () async {
                                          // showRemoveModal(context);
                                          String? enteredBy = 'Cashier';

                                          DateTime currentDate = DateTime.now();
                                          DateTime currentDateOnly = DateTime(
                                              currentDate.year,
                                              currentDate.month,
                                              currentDate.day);

                                          String textColor =
                                              "$selectedTextColor";
                                          String textHexValue = textColor
                                              .replaceAll("Color(0x", "")
                                              .replaceAll(")", "");
                                          // Color textColorCode = extractColor(backHexValue);
                                          //  int textNumericValue = int.parse(textHexValue, radix: 16);
                                          int textNumericValue =
                                              selectedTextColor.value;

                                          String backColor =
                                              "$selectedBackColor";
                                          String backHexValue = backColor
                                              .replaceAll("Color(0x", "")
                                              .replaceAll(")", "");
                                          // Color backColorCode= extractColor(backHexValue);
                                          int backNumericValue =
                                              selectedBackColor.value;

                                          if (saveItem == false) {
                                            //    await executeStoredProcedure(context,false,'CreateRecord','MstItems',['ItemName','ItemCode','SalePrice','TaxPercentage', 'EnteredBy','GroupID','ItemType','SalePrice1'], [_itemNameController.text,_itemCodeController.text,_normalSalePriceController.text,_taxPercentageController.text, enteredBy,groupId,itemType,_specialPriceController.text]);
                                            if (itemNameController
                                                .text.isEmpty) {
                                              showDialog(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return Dialog(
                                                    child: Container(
                                                      height: 500,
                                                      width: 700,
                                                      color: Colors.grey[700],
                                                      child: Column(
                                                        // crossAxisAlignment: CrossAxisAlignment.stretch,
                                                        // mainAxisSize: MainAxisSize.min,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(16.0),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .stretch,
                                                              children: [
                                                                const Center(
                                                                  child: Text(
                                                                    'Elixir POS',
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            14.0,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w500,
                                                                        color: Colors
                                                                            .white),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    height:
                                                                        10.0),
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Container(
                                                                      height:
                                                                          420,
                                                                      width:
                                                                          660,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        borderRadius:
                                                                            BorderRadius.circular(40),
                                                                      ),
                                                                      child:
                                                                          Padding(
                                                                        padding:
                                                                            const EdgeInsets.all(8.0),
                                                                        child:
                                                                            Container(
                                                                          height:
                                                                              350,
                                                                          width:
                                                                              550,

                                                                          // color: Colors.grey[200],
                                                                          decoration:
                                                                              BoxDecoration(
                                                                            border:
                                                                                Border.all(
                                                                              color: Colors.grey,
                                                                              width: 2.0,
                                                                            ),
                                                                            borderRadius:
                                                                                BorderRadius.circular(40),
                                                                          ),
                                                                          child:
                                                                              Column(
                                                                            mainAxisAlignment:
                                                                                MainAxisAlignment.center,
                                                                            children: [
                                                                              const SizedBox(height: 10),
                                                                              const Row(
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                children: [
                                                                                  Text(
                                                                                    'Item name canot left blank',
                                                                                    style: TextStyle(
                                                                                      color: Colors.black,
                                                                                      fontSize: 18,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                                  )
                                                                                ],
                                                                              ),
                                                                              const SizedBox(height: 60),
                                                                              Row(
                                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                                children: [
                                                                                  Container(
                                                                                    height: 40,
                                                                                    width: 200,
                                                                                    decoration: BoxDecoration(
                                                                                      gradient: LinearGradient(
                                                                                        begin: Alignment.topCenter,
                                                                                        end: Alignment.bottomCenter,
                                                                                        colors: [
                                                                                          Colors.grey,
                                                                                          Colors.black54
                                                                                        ],
                                                                                        stops: [
                                                                                          0.35,
                                                                                          1.0
                                                                                        ],
                                                                                      ),
                                                                                      //borderRadius: BorderRadius.circular(8.0),
                                                                                    ),
                                                                                    // decoration: BoxDecoration(
                                                                                    //   border: Border.all(
                                                                                    //     color:  Colors.black38,
                                                                                    //     width: 2.0,
                                                                                    //   ),

                                                                                    // ),
                                                                                    child: TextButton(
                                                                                      onPressed: () {
                                                                                        // TODO: Implement button logic
                                                                                        Navigator.of(context).pop();
                                                                                        Navigator.of(context).pop();
                                                                                        // ListItemGroups(context);
                                                                                      },
                                                                                      child: const Text(
                                                                                        'OK',
                                                                                        style: TextStyle(
                                                                                          color: Colors.white,
                                                                                          fontSize: 14,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                    height:
                                                                        10.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            } else {
                                              try {
                                                // setState(() {
                                                //   saveItem=true;
                                                // });

                                                // itemNameController.text = '';
                                                // itemCostPriceController.text =
                                                //     '';
                                                // itemCodeController.text = '';
                                                // normalSalePriceController.text =
                                                //     '';
                                                // activeCheckboxValue = false;
                                                // supervisorCheckboxValue = false;
                                                // _selectedRows2.clear();
                                              } catch (e) {
                                                // Default value if the file is not found or there is an error
                                              }
                                            }
                                          }
                                          // Navigator.of(context).pop();
                                          // Navigator.of(context).pop();
                                        },
                                      ),
                                      const Text("Save"),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Column(
                                    children: [
                                      TextButton(
                                        child: Image.asset(
                                            'assets/images/sales1.png'),
                                        onPressed: () async {
                                          int i = _selectedRows.first;
                                          showRemoveModal(context, i);
                                        },
                                      ),
                                      const Text("Remove"),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 1.0, // Adjust the width as needed
                                  height: 60.0, // Adjust the height as needed
                                  color: Colors.blue[900],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Column(
                                    children: [
                                      TextButton(
                                        child:
                                            Image.asset('assets/images/d8.png'),
                                        onPressed: () async {
                                          //   showRemoveModal(context);

                                          //Navigator.of(context).pop();
                                          Navigator.of(context).pop();
                                        },
                                      ),
                                      const Text("Close"),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 1.0, // Adjust the width as needed
                                  height: 60.0, // Adjust the height as needed
                                  color: Colors.blue[900],
                                ),
                              ],
                            )),
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: (Platform.isWindows)
                                ? MediaQuery.of(context).size.height * 0.22
                                : MediaQuery.of(context).size.height * 0.32,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: Container(
                                    height: (Platform.isWindows)
                                        ? MediaQuery.of(context).size.height *
                                            0.25
                                        : MediaQuery.of(context).size.height *
                                            0.29,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Group:        ',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            const SizedBox(width: 3),
                                            ValueListenableBuilder<bool>(
                                              valueListenable:
                                                  _isDropdownOpenNotifier,
                                              builder: (context, isDropdownOpen,
                                                  child) {
                                                return Stack(
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        _isDropdownOpenNotifier
                                                                .value =
                                                            !_isDropdownOpenNotifier
                                                                .value;
                                                      },
                                                      child: Container(
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.03,
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.14,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              _isDropdownOpenNotifier
                                                                      .value
                                                                  ? Colors.blue
                                                                  : Colors.grey
                                                                      .shade300,
                                                          border: Border.all(
                                                              color: Colors.grey
                                                                  .shade500,
                                                              width: 1.0),
                                                        ),
                                                        child: Center(
                                                          child: Padding(
                                                            padding: EdgeInsets.only(
                                                                bottom: (Platform
                                                                        .isWindows)
                                                                    ? 4.0
                                                                    : 0.0,
                                                                left: 8),
                                                            child:
                                                                TextFormField(
                                                              controller: TextEditingController(
                                                                  text: _selectedItem
                                                                      .toUpperCase()),
                                                              style: TextStyle(
                                                                color: _isDropdownOpenNotifier
                                                                        .value
                                                                    ? Colors
                                                                        .white
                                                                    : Colors
                                                                        .black,
                                                                fontSize: 12,
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .left,
                                                              decoration:
                                                                  InputDecoration(
                                                                // hintText:
                                                                //     'Select an item',
                                                                border:
                                                                    InputBorder
                                                                        .none,
                                                              ),
                                                              onTap: () {
                                                                _isDropdownOpenNotifier
                                                                        .value =
                                                                    !_isDropdownOpenNotifier
                                                                        .value;
                                                              },
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      right:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width *
                                                              0.13,
                                                      top:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height *
                                                              0.18,
                                                      // bottom:MediaQuery.of(context).size.width* 0.05,
                                                      child: InkWell(
                                                        onTap: () {
                                                          _isDropdownOpenNotifier
                                                                  .value =
                                                              !_isDropdownOpenNotifier
                                                                  .value;
                                                        },
                                                        child: Icon(Icons
                                                            .arrow_drop_down),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            ),
                                            const SizedBox(width: 3),
                                            Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.grey),
                                                color: Colors.grey[300],
                                              ),
                                              width: 28,
                                              height: 25,
                                              child: Center(
                                                child: TextButton(
                                                  onPressed: () {
                                                    _showAddGroupModal1(context,
                                                        'Add', setState);
                                                  },
                                                  child: Image.asset(
                                                      'assets/images/plus.png',
                                                      width: 20,
                                                      height: 20),
                                                ),
                                              ),
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Dept.:',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.09,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  //color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(
                                                            bottom: (Platform
                                                                    .isWindows)
                                                                ? 8.0
                                                                : 0.0,
                                                            left: 6),
                                                        child: TextFormField(
                                                          readOnly: true,
                                                          controller:
                                                              departmentController,
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                          decoration:
                                                              const InputDecoration(
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ))),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Item Name: ',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.155,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(
                                                            bottom: (Platform
                                                                    .isWindows)
                                                                ? 8.0
                                                                : 0.0,
                                                            left: 6),
                                                        child: TextFormField(
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .allow(
                                                              RegExp(
                                                                  r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                                            ),
                                                          ],
                                                          controller:
                                                              itemNameController,
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                          decoration:
                                                              const InputDecoration(
                                                            // hintText: 'Enter text',
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ))),
                                              ),
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Code: ',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.09,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(
                                                            bottom: (Platform
                                                                    .isWindows)
                                                                ? 8.0
                                                                : 0.0,
                                                            left: 6),
                                                        child: TextFormField(
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .digitsOnly
                                                          ],
                                                          controller:
                                                              itemCodeController,
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                          decoration:
                                                              const InputDecoration(
                                                            // hintText: 'Enter text',
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ))),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Arabic Name:',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.266,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(
                                                            bottom: (Platform
                                                                    .isWindows)
                                                                ? 8.0
                                                                : 0.0,
                                                            left: 6),
                                                        child: TextField(
                                                          // autofocus: true,
                                                          // controller: _textEditingController,
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                          decoration:
                                                              InputDecoration(
                                                            // hintText: 'Enter text',
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ))),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 3),
                                        Row(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Normal Sale Price:',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.06,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                  padding: EdgeInsets.only(
                                                      bottom:
                                                          (Platform.isWindows)
                                                              ? 8.0
                                                              : 0.0,
                                                      left: 6),
                                                  child: TextFormField(
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .allow(
                                                        RegExp(
                                                            r'[.0-9\s]'), // Allow only letters, numbers, and spaces
                                                      ),
                                                    ],
                                                    controller:
                                                        normalSalePriceController,
                                                    style:
                                                        TextStyle(fontSize: 12),
                                                    decoration:
                                                        const InputDecoration(
                                                      // hintText: 'Enter text',
                                                      border: InputBorder.none,
                                                    ),
                                                  ),
                                                )),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Tax %',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.033,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(
                                                            bottom: (Platform
                                                                    .isWindows)
                                                                ? 8.0
                                                                : 0.0,
                                                            left: 6),
                                                        child: TextFormField(
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .allow(
                                                              RegExp(
                                                                  r'[.0-9\s]'), // Allow only letters, numbers, and spaces
                                                            ),
                                                          ],
                                                          controller:
                                                              taxPercentageController,
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                          decoration:
                                                              const InputDecoration(
                                                            // hintText: 'Enter text',
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ))),
                                              ),
                                            ),
                                            StatefulBuilder(builder:
                                                (BuildContext context,
                                                    StateSetter setState) {
                                              return Transform.scale(
                                                scale: (Platform.isWindows)
                                                    ? 0.8
                                                    : 0.5,
                                                child: Checkbox(
                                                  activeColor:
                                                      Colors.transparent,
                                                  checkColor: Colors.black,
                                                  //  hoverColor: Colors.grey[200],
                                                  side: BorderSide(
                                                      color: Colors.black,
                                                      width: 1.0),
                                                  value:
                                                      supervisorCheckboxValue,
                                                  onChanged: (bool? value) {
                                                    // Handle checkbox onChanged event here
                                                    setState(() {
                                                      supervisorCheckboxValue =
                                                          value!;
                                                    });
                                                  },
                                                ),
                                              );
                                            }),
                                            const Text(
                                              'Supervisor can change sale rate during sales',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Row(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text(
                                                  'Special Sale Price: ',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.06,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                    child: Padding(
                                                        padding: EdgeInsets.only(
                                                            bottom: (Platform
                                                                    .isWindows)
                                                                ? 8.0
                                                                : 0.0,
                                                            left: 6),
                                                        child: TextField(
                                                          inputFormatters: [
                                                            FilteringTextInputFormatter
                                                                .allow(
                                                              RegExp(
                                                                  r'[.0-9\s]'), // Allow only letters, numbers, and spaces
                                                            ),
                                                          ],
                                                          controller:
                                                              specialPriceController,
                                                          // autofocus: true,
                                                          style: TextStyle(
                                                              fontSize: 12),
                                                          decoration:
                                                              InputDecoration(
                                                            // hintText: 'Enter text',
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ))),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.all(
                                                  (Platform.isWindows)
                                                      ? 6.0
                                                      : 2),
                                              child: Text('Note:',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.13,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.03,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: Center(
                                                  child: Padding(
                                                      padding: EdgeInsets.only(
                                                          bottom: (Platform
                                                                  .isWindows)
                                                              ? 8.0
                                                              : 0.0,
                                                          left: 6),
                                                      child: TextField(
                                                        inputFormatters: [
                                                          FilteringTextInputFormatter
                                                              .allow(
                                                            RegExp(
                                                                r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                                          ),
                                                        ],
                                                        // controller: _specialPriceController,
                                                        decoration:
                                                            InputDecoration(
                                                          // hintText: 'Enter text',
                                                          border:
                                                              InputBorder.none,
                                                          //contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 0.0),
                                                        ),
                                                        // isDense: true, // Reduces the height of the text field
                                                        style: TextStyle(
                                                            fontSize: 12), //
                                                      )),
                                                ),
                                              ),
                                            ),
                                            StatefulBuilder(builder:
                                                (BuildContext context,
                                                    StateSetter setState) {
                                              return Transform.scale(
                                                  scale: (Platform.isWindows)
                                                      ? 0.7
                                                      : 0.5,
                                                  child: Checkbox(
                                                    value: activeCheckboxValue,
                                                    activeColor:
                                                        Colors.transparent,
                                                    checkColor: Colors.black,
                                                    //  hoverColor: Colors.grey[200],
                                                    side: BorderSide(
                                                        color: Colors.black,
                                                        width: 1.0),
                                                    onChanged: (bool? value) {
                                                      // Handle checkbox onChanged event here
                                                      setState(() {
                                                        activeCheckboxValue =
                                                            value!;
                                                      });
                                                    },
                                                  ));
                                            }),
                                            const Text(
                                              'Active',
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Row(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.all(6.0),
                                              child: Text('Cost Price: ',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 12)),
                                            ),
                                            Center(
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 33.0),
                                                child: Container(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.06,
                                                  height: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.03,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    border: Border.all(
                                                        color: Colors.black,
                                                        width: 0.5),
                                                  ),
                                                  child: Center(
                                                      child: Padding(
                                                          padding: EdgeInsets.only(
                                                              bottom: (Platform
                                                                      .isWindows)
                                                                  ? 8.0
                                                                  : 0.0,
                                                              left: 6),
                                                          child: TextField(
                                                            inputFormatters: [
                                                              FilteringTextInputFormatter
                                                                  .allow(
                                                                RegExp(
                                                                    r'[a-zA-Z0-9\s]'), // Allow only letters, numbers, and spaces
                                                              ),
                                                            ],
                                                            controller:
                                                                itemCostPriceController,
                                                            // autofocus: true,
                                                            style: TextStyle(
                                                                fontSize: 12),
                                                            decoration:
                                                                InputDecoration(
                                                              // hintText: 'Enter text',
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                            ),
                                                          ))),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  flex: (Platform.isWindows) ? 1 : 2,
                                  child: Padding(
                                      padding: EdgeInsets.only(
                                          top: 4.0, bottom: 4.0),
                                      child: Container(
                                        //   width: 140,

                                        height: (Platform.isWindows)
                                            ? MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.2
                                            : MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.22,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.grey.shade300),
                                        ),
                                        child: StatefulBuilder(
                                          builder: (BuildContext context,
                                              StateSetter setState) {
                                            return Column(
                                              children: [
                                                const Text(
                                                  'Item Type',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Row(
                                                  //mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Transform.scale(
                                                        scale: 0.8,
                                                        child: Radio(
                                                          value: 1,
                                                          groupValue:
                                                              selectedRadioValue,
                                                          onChanged:
                                                              (int? value) {
                                                            // Handle radio button onChanged event here
                                                            setState(() {
                                                              selectedRadioValue =
                                                                  value!;

                                                              itemType =
                                                                  'Normal';
                                                            });
                                                          },
                                                        )),
                                                    const Text(
                                                      'Normal',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  //mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Transform.scale(
                                                        scale: 0.8,
                                                        child: Radio(
                                                          value: 2,
                                                          groupValue:
                                                              selectedRadioValue,
                                                          onChanged:
                                                              (int? value) {
                                                            // Handle radio button onChanged event here
                                                            setState(() {
                                                              selectedRadioValue =
                                                                  value!;

                                                              itemType =
                                                                  'Topup';
                                                            });
                                                          },
                                                        )),
                                                    Container(
                                                        width: 40,
                                                        child: const Text(
                                                          'TopUp/Modifier',
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        )),
                                                  ],
                                                ),
                                                // const SizedBox(height: 12),
                                                Spacer(),
                                                Row(
                                                  children: [
                                                    Checkbox(
                                                      value: checkboxValue,
                                                      onChanged: (bool? value) {
                                                        // Handle checkbox onChanged event here
                                                        setState(() {
                                                          checkboxValue =
                                                              value!;
                                                        });
                                                      },
                                                    ),
                                                    const Text(
                                                      'Offer Item',
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                      )),
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Container(
                                        //   width: 140,

                                        height: (Platform.isWindows)
                                            ? MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.17
                                            : MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.24,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: Colors.grey.shade300),
                                        ),
                                        child: Padding(
                                            padding: EdgeInsets.all(2.0),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 6),
                                                        child: Text(
                                                          'Extra Options',
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        )),
                                                    Spacer(),
                                                    Center(
                                                      child: Container(
                                                        width: 35,
                                                        height: 20,
                                                        color: Colors.grey[300],
                                                        child: TextButton(
                                                          onPressed: () {
                                                            //  columns2=['Extra Option Name'];
                                                            // data2=[{'Extra Option Name':'hiiii'}];
                                                            // Add button click logic here
                                                          },
                                                          child: const Text(
                                                              '..',
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      10)),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                StatefulBuilder(builder:
                                                    (BuildContext context,
                                                        StateSetter setState) {
                                                  return Container(
                                                    // height:160,
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey,
                                                      border: Border.all(
                                                          color: Colors.black,
                                                          width: 1.0),
                                                    ),
                                                    child:
                                                        buildDynamicDataTable1(
                                                            context, setState),
                                                  );
                                                }),
                                              ],
                                            ))),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * 0.027,
                            //  color: Colors.grey[300],
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xFFD4D6DC),
                                  Color(0xFFA0A1A3),

                                  Color(0xFF848484),
                                  // Colors.black,
                                ],
                                stops: [0.4, 0.7, 1.0],
                              ),
                              border: Border.all(
                                  color: Colors.grey.shade500, width: 1.0),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Text(
                                'Item Settings',
                                style: TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 12),
                              ),
                            )),
                        // DefaultTabController(
                        //   length: 5,
                        //   child:
                        StatefulBuilder(builder:
                            (BuildContext context, StateSetter setState) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * 0.297,
                            color: Colors.grey[
                                400], // Set a specific height or use a height constraint that fits your layout
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Container(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.29,
                                      width: MediaQuery.of(context).size.width *
                                          0.05,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                onTap: () {
                                                  setState(() {
                                                    _selectedIndex = 0;
                                                  });
                                                },
                                                child: Container(
                                                  width: 140,
                                                  height: 25,
                                                  color: _selectedIndex == 0
                                                      ? Colors.white
                                                      : Colors.transparent,
                                                  child: Center(
                                                    child: Text(
                                                      'Appearance           ',
                                                      style: TextStyle(
                                                        color: Colors.black87,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )),
                                          Container(
                                            width: 140,
                                            height:
                                                1, // Set the width to 1 pixel
                                            color: Colors
                                                .grey, // Optionally, you can set a color to make it visible
                                          ),
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedIndex = 1;
                                                    });
                                                  },
                                                  child: Container(
                                                    width: 140,
                                                    height: 25,
                                                    color: _selectedIndex == 1
                                                        ? Colors.white
                                                        : Colors.transparent,
                                                    child: Center(
                                                      child: Text(
                                                        'Combos                   ',
                                                        style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ),
                                                  ))),
                                          Container(
                                            width: 140,
                                            height:
                                                1, // Set the width to 1 pixel
                                            color: Colors
                                                .grey, // Optionally, you can set a color to make it visible
                                          ),
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedIndex = 2;
                                                    });
                                                  },
                                                  child: Container(
                                                    width: 140,
                                                    height: 25,
                                                    color: _selectedIndex == 2
                                                        ? Colors.white
                                                        : Colors.transparent,
                                                    child: Center(
                                                      child: Text(
                                                        'Recipe Management',
                                                        style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ),
                                                  ))),
                                          Container(
                                            width: 140,
                                            height:
                                                1, // Set the width to 1 pixel
                                            color: Colors
                                                .grey, // Optionally, you can set a color to make it visible
                                          ),
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedIndex = 3;
                                                    });
                                                  },
                                                  child: Container(
                                                    width: 140,
                                                    height: 25,
                                                    color: _selectedIndex == 3
                                                        ? Colors.white
                                                        : Colors.transparent,
                                                    child: Center(
                                                      child: Text(
                                                        'Kitchen Display Unit',
                                                        style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ),
                                                  ))),
                                          Container(
                                            width: 140,
                                            height:
                                                1, // Set the width to 1 pixel
                                            color: Colors
                                                .grey, // Optionally, you can set a color to make it visible
                                          ),
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedIndex = 4;
                                                    });
                                                  },
                                                  child: Container(
                                                    width: 140,
                                                    height: 25,
                                                    color: _selectedIndex == 4
                                                        ? Colors.white
                                                        : Colors.transparent,
                                                    child: Center(
                                                      child: Text(
                                                        'Modifiers                  ',
                                                        style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ),
                                                  ))),
                                          Container(
                                            width: 140,
                                            height:
                                                1, // Set the width to 1 pixel
                                            color: Colors
                                                .grey, // Optionally, you can set a color to make it visible
                                          ),
                                          Align(
                                              alignment: Alignment.centerLeft,
                                              child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      _selectedIndex = 5;
                                                    });
                                                  },
                                                  child: Container(
                                                    width: 140,
                                                    height: 25,
                                                    color: _selectedIndex == 5
                                                        ? Colors.white
                                                        : Colors.transparent,
                                                    child: Center(
                                                      child: Text(
                                                        'Online Provider Rate      ',
                                                        style: TextStyle(
                                                          color: Colors.black87,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ),
                                                  ))),
                                          Container(
                                            width: 140,
                                            height:
                                                1, // Set the width to 1 pixel
                                            color: Colors
                                                .grey, // Optionally, you can set a color to make it visible
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 1.0,
                                  height:
                                      MediaQuery.of(context).size.height * 0.4,
                                  color: Colors.grey,
                                ),
                                Expanded(
                                  flex: 6,
                                  child: Container(
                                    color: Colors.white,
                                    width: MediaQuery.of(context).size.width *
                                        0.445,
                                    height: MediaQuery.of(context).size.height *
                                        0.291,
                                    child: Row(
                                      children: [
                                        (_selectedIndex == 0)
                                            ? Column(
                                                children: [
                                                  Container(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.445,
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.03,
                                                    color: Colors.grey[600],
                                                    child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 4),
                                                        child: Align(
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            child: const Text(
                                                              'Appearance',
                                                              style: TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                            ))),
                                                  ),
                                                  Container(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.445,
                                                    height:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .height *
                                                            0.26,
                                                    child: Row(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(16.0),
                                                          child: Column(
                                                            children: [
                                                              const Text(
                                                                  'Item Image',
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500)),
                                                              Container(
                                                                width: 220,
                                                                height: 150,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .grey),
                                                                ),
                                                                child: Center(
                                                                  child: Column(
                                                                    children: [
                                                                      Padding(
                                                                        padding:
                                                                            const EdgeInsets.all(8.0),
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              Row(
                                                                            children: [
                                                                              Container(
                                                                                height: 100,
                                                                                width: 200,
                                                                                decoration: BoxDecoration(
                                                                                  border: Border.all(color: Colors.black),
                                                                                ),
                                                                                child: selectedImage != null
                                                                                    ? Image.file(
                                                                                        selectedImage!,
                                                                                        fit: BoxFit.cover,
                                                                                      )
                                                                                    : Container(
                                                                                        height: 100,
                                                                                      ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Row(
                                                                        children: [
                                                                          Padding(
                                                                            padding:
                                                                                const EdgeInsets.only(left: 30.0),
                                                                            child:
                                                                                InkWell(
                                                                              onTap: () async {},
                                                                              child: const Text(
                                                                                'Add Image',
                                                                                style: TextStyle(
                                                                                  fontSize: 10,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Padding(
                                                                            padding:
                                                                                const EdgeInsets.only(left: 40),
                                                                            child:
                                                                                InkWell(
                                                                              onTap: () {
                                                                                setState(() {
                                                                                  selectedImage = null;
                                                                                  //   _showAddItemModal(context);
                                                                                });
                                                                              },
                                                                              child: const Text(
                                                                                'Clear Image',
                                                                                style: TextStyle(
                                                                                  fontSize: 10,
                                                                                  color: Colors.black,
                                                                                  fontWeight: FontWeight.w600,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(16.0),
                                                          child: Column(
                                                            children: [
                                                              const Text(
                                                                'Item Menu Button Color',
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600),
                                                              ),
                                                              StatefulBuilder(
                                                                builder: (BuildContext
                                                                        context,
                                                                    StateSetter
                                                                        setState) {
                                                                  return Container(
                                                                    width: 220,
                                                                    height: 150,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      border: Border.all(
                                                                          color: Colors
                                                                              .grey,
                                                                          width:
                                                                              1.0),
                                                                    ),
                                                                    child:
                                                                        Center(
                                                                      child:
                                                                          Column(
                                                                        children: [
                                                                          Padding(
                                                                            padding:
                                                                                const EdgeInsets.all(8.0),
                                                                            child:
                                                                                Center(
                                                                              child: Row(
                                                                                children: [
                                                                                  Center(
                                                                                    child: Container(
                                                                                      height: 90,
                                                                                      width: 200,
                                                                                      decoration: BoxDecoration(
                                                                                        color: selectedBackColor,
                                                                                        border: Border.all(
                                                                                          color: selectedTextColor,
                                                                                          width: 1,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                              height: 6),
                                                                          Row(
                                                                            children: [
                                                                              Padding(
                                                                                padding: const EdgeInsets.only(left: 30),
                                                                                child: InkWell(
                                                                                  onTap: () {},
                                                                                  child: const Text(
                                                                                    'Text Color',
                                                                                    style: TextStyle(
                                                                                      fontSize: 10,
                                                                                      color: Colors.black,
                                                                                      fontWeight: FontWeight.w600,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              const SizedBox(width: 50),
                                                                              Padding(
                                                                                padding: const EdgeInsets.all(2.0),
                                                                                child: InkWell(
                                                                                  onTap: () {},
                                                                                  child: const Text(
                                                                                    'Back Color',
                                                                                    style: TextStyle(
                                                                                      fontSize: 10,
                                                                                      color: Colors.black,
                                                                                      fontWeight: FontWeight.w600,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(
                                                                              height: 5),
                                                                          const Center(
                                                                            child:
                                                                                Row(
                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                              children: [
                                                                                Center(
                                                                                  child: Text(
                                                                                    'Set As Default',
                                                                                    style: TextStyle(
                                                                                      fontSize: 10,
                                                                                      color: Colors.black,
                                                                                      fontWeight: FontWeight.w500,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              )
                                            : (_selectedIndex == 1)
                                                ? Column(
                                                    children: [
                                                      Container(
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.445,
                                                        height: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .height *
                                                            0.03,
                                                        color: Colors.grey[600],
                                                        child: Row(
                                                          children: [
                                                            const Text(
                                                              'Combos',
                                                              style: TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500),
                                                            ),
                                                            const Spacer(),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                          .only(
                                                                      right:
                                                                          40.0,
                                                                      top: 2,
                                                                      bottom:
                                                                          2),
                                                              child: Container(
                                                                color: Colors
                                                                    .grey
                                                                    .shade300,
                                                                child:
                                                                    TextButton(
                                                                  onPressed:
                                                                      () {
                                                                    // TODO: Implement row adding logic
                                                                  },
                                                                  style: TextButton
                                                                      .styleFrom(
                                                                    primary: Colors
                                                                        .black,
                                                                  ),
                                                                  child: const Text(
                                                                      'Add Combo'),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        height:
                                                            MediaQuery.sizeOf(
                                                                        context)
                                                                    .height *
                                                                0.035,
                                                        width: MediaQuery.of(
                                                                    context)
                                                                .size
                                                                .width *
                                                            0.445,
                                                        color: Colors.white60,
                                                        child: Center(
                                                          child: Row(
                                                            children: [
                                                              const Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            6.0),
                                                                child: Text(
                                                                    'Combo Item:',
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        fontSize:
                                                                            10)),
                                                              ),
                                                              Center(
                                                                child:
                                                                    Container(
                                                                  width: 200,
                                                                  height: 20,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    border: Border.all(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade700),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            8.0),
                                                                    child:
                                                                        TextField(
                                                                      controller:
                                                                          comboItemController,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        // hintText: 'Enter text',
                                                                        border:
                                                                            InputBorder.none,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              const Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            6.0),
                                                                child: Text(
                                                                    'Qty:',
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        fontSize:
                                                                            10)),
                                                              ),
                                                              Center(
                                                                child:
                                                                    Container(
                                                                  width: 50,
                                                                  height: 20,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    border: Border.all(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade700),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            8.0),
                                                                    child:
                                                                        TextField(
                                                                      // controller:
                                                                      // quantityController,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        // hintText: 'Enter text',
                                                                        border:
                                                                            InputBorder.none,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              const Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            6.0),
                                                                child: Text(
                                                                    'Extra Charge:',
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        fontSize:
                                                                            10)),
                                                              ),
                                                              Center(
                                                                child:
                                                                    Container(
                                                                  width: 70,
                                                                  height: 20,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    border: Border.all(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade700),
                                                                  ),
                                                                  child:
                                                                      Padding(
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            8.0),
                                                                    child:
                                                                        TextField(
                                                                      controller:
                                                                          extraChargeController,
                                                                      decoration:
                                                                          InputDecoration(
                                                                        // hintText: 'Enter text',
                                                                        border:
                                                                            InputBorder.none,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                        3.0),
                                                                child: StatefulBuilder(builder:
                                                                    (BuildContext
                                                                            context,
                                                                        StateSetter
                                                                            setState) {
                                                                  return Checkbox(
                                                                    value:
                                                                        defaultSelectionCheckboxValue,
                                                                    onChanged:
                                                                        (bool?
                                                                            value) {
                                                                      // Handle checkbox onChanged event here
                                                                      setState(
                                                                          () {
                                                                        defaultSelectionCheckboxValue =
                                                                            value!;
                                                                      });
                                                                    },
                                                                  );
                                                                }),
                                                              ),
                                                              const Text(
                                                                  'Default Selection'),
                                                              SizedBox(
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    0.05,
                                                              ),
                                                              Center(
                                                                child:
                                                                    Container(
                                                                  width: 50,
                                                                  height: 20,
                                                                  color: Colors
                                                                          .grey[
                                                                      500],
                                                                  child:
                                                                      TextButton(
                                                                    onPressed:
                                                                        () {
                                                                      // Add button click logic here
                                                                    },
                                                                    child: const Text(
                                                                        'Copy',
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.black,
                                                                            fontSize: 10)),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    0.003,
                                                              ),
                                                              Center(
                                                                child:
                                                                    Container(
                                                                  width: 50,
                                                                  height: 20,
                                                                  color: Colors
                                                                          .grey[
                                                                      500],
                                                                  child:
                                                                      TextButton(
                                                                    onPressed:
                                                                        () {
                                                                      // Add button click logic here
                                                                    },
                                                                    child: const Text(
                                                                        'Paste',
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.black,
                                                                            fontSize: 10)),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Center(
                                                        child: Container(
                                                          height:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .height *
                                                                  0.223,
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.445,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors.grey,
                                                            border: Border.all(
                                                                color: Colors
                                                                    .black,
                                                                width:
                                                                    1), // Add a border to the table
                                                          ),
                                                          child: YourDataTable(
                                                            comboItems:
                                                                comboItems,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                : (_selectedIndex == 2)
                                                    ? Column(
                                                        children: [
                                                          Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.445,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.03,
                                                            color: Colors
                                                                .grey[600],
                                                            child: Row(
                                                              children: [
                                                                const Text(
                                                                  'Recipe Management',
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      color: Colors
                                                                          .white,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500),
                                                                ),
                                                                const Spacer(),
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                          .only(
                                                                      right:
                                                                          16.0,
                                                                      bottom: 2,
                                                                      top: 2),
                                                                  child:
                                                                      Container(
                                                                    color: Colors
                                                                        .grey
                                                                        .shade300,
                                                                    child:
                                                                        TextButton(
                                                                      onPressed:
                                                                          () {
                                                                        // TODO: Implement row adding logic
                                                                      },
                                                                      style: TextButton
                                                                          .styleFrom(
                                                                        primary:
                                                                            Colors.black,
                                                                      ),
                                                                      child: const Text(
                                                                          'Add Raw Material'),
                                                                    ),
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                          Container(
                                                            height: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .height *
                                                                0.035,
                                                            width: MediaQuery
                                                                        .sizeOf(
                                                                            context)
                                                                    .width *
                                                                0.445,
                                                            color:
                                                                Colors.white60,
                                                            child: Row(
                                                              children: [
                                                                const Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              6.0),
                                                                  child: Text(
                                                                      'Raw Material:',
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          fontSize:
                                                                              10)),
                                                                ),
                                                                Center(
                                                                  child:
                                                                      Container(
                                                                    width: 270,
                                                                    height: 20,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      border: Border.all(
                                                                          color:
                                                                              Colors.grey),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              8.0),
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            rawMaterialNameController,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          // hintText: 'Enter text',
                                                                          border:
                                                                              InputBorder.none,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    width: 5),
                                                                Center(
                                                                  child:
                                                                      Container(
                                                                    width: 30,
                                                                    height: 30,
                                                                    color: Colors
                                                                            .grey[
                                                                        200],
                                                                    child:
                                                                        Align(
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      child:
                                                                          IconButton(
                                                                        iconSize:
                                                                            15,
                                                                        icon:
                                                                            const Icon(
                                                                          Icons
                                                                              .add,
                                                                          color:
                                                                              Colors.lightGreen,
                                                                        ),
                                                                        onPressed:
                                                                            () {
                                                                          // Add your onPressed logic here
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                const Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              6.0),
                                                                  child: Text(
                                                                      'Qty:',
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .black,
                                                                          fontWeight: FontWeight
                                                                              .w500,
                                                                          fontSize:
                                                                              10)),
                                                                ),
                                                                Center(
                                                                  child:
                                                                      Container(
                                                                    width: 70,
                                                                    height: 20,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      border: Border.all(
                                                                          color:
                                                                              Colors.grey),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              8.0),
                                                                      child:
                                                                          TextFormField(
                                                                        controller:
                                                                            rawMaterialquantityController,
                                                                        decoration:
                                                                            InputDecoration(
                                                                          // hintText: 'Enter text',
                                                                          border:
                                                                              InputBorder.none,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Row(children: [
                                                            Center(
                                                              child: Container(
                                                                height: MediaQuery.sizeOf(
                                                                            context)
                                                                        .height *
                                                                    0.22,
                                                                width: MediaQuery.sizeOf(
                                                                            context)
                                                                        .width *
                                                                    0.34,
                                                                child:
                                                                    DataTable(
                                                                  columnSpacing:
                                                                      40, // Adjust the spacing between columns
                                                                  headingRowHeight:
                                                                      25, // Adjust the height of the table header
                                                                  headingRowColor:
                                                                      MaterialStateColor.resolveWith(
                                                                          (states) =>
                                                                              Colors.white), // just the height of data rows
                                                                  dataRowColor:
                                                                      MaterialStateColor.resolveWith(
                                                                          (states) =>
                                                                              Colors.grey), // Set the row color
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                        .grey,
                                                                    border: Border.all(
                                                                        color: Colors
                                                                            .black,
                                                                        width:
                                                                            1), // Add a border to the table
                                                                  ),
                                                                  columns: [
                                                                    DataColumn(
                                                                      label: Container(
                                                                          decoration: const BoxDecoration(
                                                                            border:
                                                                                Border(
                                                                              right: BorderSide(
                                                                                color: Colors.grey,
                                                                                width: 1.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                          height: 25,
                                                                          child: const Center(
                                                                              child: Text(
                                                                            'Raw Material',
                                                                            style:
                                                                                TextStyle(fontSize: 12),
                                                                          ))),
                                                                      tooltip:
                                                                          'Raw Material',
                                                                      // Add custom styling to the table header
                                                                    ),
                                                                    DataColumn(
                                                                      label: Container(
                                                                          decoration: const BoxDecoration(
                                                                            //color: Colors.grey,
                                                                            border:
                                                                                Border(
                                                                              right: BorderSide(
                                                                                color: Colors.grey,
                                                                                width: 1.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                          height: 25,
                                                                          child: const Center(
                                                                              child: Text(
                                                                            'Qty',
                                                                            style:
                                                                                TextStyle(fontSize: 12),
                                                                          ))),
                                                                      tooltip:
                                                                          'Qty',
                                                                      // Add custom styling to the table header
                                                                    ),
                                                                    DataColumn(
                                                                      label: Container(
                                                                          decoration: const BoxDecoration(
                                                                            border:
                                                                                Border(
                                                                              right: BorderSide(
                                                                                color: Colors.grey,
                                                                                width: 1.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                          height: 25,
                                                                          child: const Center(
                                                                              child: Text(
                                                                            'Unit',
                                                                            style:
                                                                                TextStyle(fontSize: 12),
                                                                          ))),
                                                                      tooltip:
                                                                          'Unit',
                                                                      // Add custom styling to the table header
                                                                    ),
                                                                    DataColumn(
                                                                      label: Container(
                                                                          decoration: const BoxDecoration(
                                                                            border:
                                                                                Border(
                                                                              right: BorderSide(
                                                                                color: Colors.grey,
                                                                                width: 1.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                          height: 25,
                                                                          child: const Center(
                                                                              child: Text(
                                                                            'Rate',
                                                                            style:
                                                                                TextStyle(fontSize: 12),
                                                                          ))),
                                                                      tooltip:
                                                                          'Rate',
                                                                      // Add custom styling to the table header
                                                                    ),
                                                                    DataColumn(
                                                                      label: Container(
                                                                          decoration: const BoxDecoration(
                                                                            border:
                                                                                Border(
                                                                              right: BorderSide(
                                                                                color: Colors.grey,
                                                                                width: 1.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                          height: 25,
                                                                          child: const Center(
                                                                              child: Text(
                                                                            'Total',
                                                                            style:
                                                                                TextStyle(fontSize: 12),
                                                                          ))),
                                                                      tooltip:
                                                                          'Total',
                                                                      // Add custom styling to the table header
                                                                    ),
                                                                    DataColumn(
                                                                      label: Container(
                                                                          decoration: const BoxDecoration(
                                                                            border:
                                                                                Border(
                                                                              right: BorderSide(
                                                                                color: Colors.grey,
                                                                                width: 1.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                          height: 25,
                                                                          child: const Center(
                                                                              child: Text(
                                                                            '',
                                                                            style:
                                                                                TextStyle(fontSize: 12),
                                                                          ))),
                                                                      tooltip:
                                                                          '',
                                                                      // Add custom styling to the table header
                                                                    ),
                                                                  ],
                                                                  rows: const [
                                                                    // DataRow(cells: [
                                                                    //   DataCell(Text('John')),
                                                                    //   DataCell(Text('25')),
                                                                    //   DataCell(Text('john@example.com')),
                                                                    // ]),
                                                                  ],
                                                                ),
                                                              ),
                                                            )
                                                          ]),
                                                        ],
                                                      )
                                                    : (_selectedIndex == 3)
                                                        ? Column(
                                                            children: [
                                                              Container(
                                                                width: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .width *
                                                                    0.445,
                                                                height: MediaQuery.of(
                                                                            context)
                                                                        .size
                                                                        .height *
                                                                    0.03,
                                                                color: Colors
                                                                    .grey[600],
                                                                child:
                                                                    const Text(
                                                                  'Kitchen Display Unit',
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      color: Colors
                                                                          .white,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500),
                                                                ),
                                                              ),
                                                              Center(
                                                                child:
                                                                    Container(
                                                                  height: MediaQuery.sizeOf(
                                                                              context)
                                                                          .height *
                                                                      0.26,
                                                                  width: MediaQuery.sizeOf(
                                                                              context)
                                                                          .width *
                                                                      0.4,
                                                                  child:
                                                                      DataTable(
                                                                    columnSpacing:
                                                                        40, // Adjust the spacing between columns
                                                                    headingRowHeight:
                                                                        25, // Adjust the height of the table header
                                                                    headingRowColor:
                                                                        MaterialStateColor.resolveWith((states) =>
                                                                            Colors.white), // just the height of data rows
                                                                    dataRowColor:
                                                                        MaterialStateColor.resolveWith((states) =>
                                                                            Colors.grey), // Set the row color
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .grey,
                                                                      border: Border.all(
                                                                          color: Colors
                                                                              .black,
                                                                          width:
                                                                              1), // Add a border to the table
                                                                    ),
                                                                    columns: [
                                                                      DataColumn(
                                                                        label: Container(
                                                                            decoration: const BoxDecoration(
                                                                              border: Border(
                                                                                right: BorderSide(
                                                                                  color: Colors.grey,
                                                                                  width: 1.0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                            height: 25,
                                                                            child: const Center(
                                                                                child: Text(
                                                                              'KDU',
                                                                              style: TextStyle(fontSize: 12),
                                                                            ))),
                                                                        tooltip:
                                                                            'KDU',
                                                                        // Add custom styling to the table header
                                                                      ),
                                                                      DataColumn(
                                                                        label: Container(
                                                                            decoration: const BoxDecoration(
                                                                              //color: Colors.grey,
                                                                              border: Border(
                                                                                right: BorderSide(
                                                                                  color: Colors.grey,
                                                                                  width: 1.0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                            height: 25,
                                                                            child: const Center(
                                                                                child: Text(
                                                                              'Hide',
                                                                              style: TextStyle(fontSize: 12),
                                                                            ))),
                                                                        tooltip:
                                                                            'Hide',
                                                                        // Add custom styling to the table header
                                                                      ),
                                                                    ],
                                                                    rows: List<
                                                                        DataRow>.generate(
                                                                      kduNames
                                                                          .length,
                                                                      (index) =>
                                                                          DataRow(
                                                                        cells: [
                                                                          DataCell(
                                                                              Text(kduNames[index])),
                                                                          DataCell(
                                                                              Text('')),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          )
                                                        : (_selectedIndex == 4)
                                                            ? Column(
                                                                children: [
                                                                  Container(
                                                                    width: MediaQuery.of(context)
                                                                            .size
                                                                            .width *
                                                                        0.445,
                                                                    height: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.03,
                                                                    color: Colors
                                                                            .grey[
                                                                        600],
                                                                    child: Row(
                                                                      children: [
                                                                        const Text(
                                                                          'Modifiers',
                                                                          style: TextStyle(
                                                                              fontSize: 12,
                                                                              color: Colors.white,
                                                                              fontWeight: FontWeight.w500),
                                                                        ),
                                                                        const Spacer(),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Center(
                                                                    child:
                                                                        Container(
                                                                      height: MediaQuery.sizeOf(context)
                                                                              .height *
                                                                          0.26,
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.445,
                                                                      child: DataTable(
                                                                          columnSpacing: 40, // Adjust the spacing between columns
                                                                          headingRowHeight: 25, // Adjust the height of the table header
                                                                          headingRowColor: MaterialStateColor.resolveWith((states) => Colors.white), // just the height of data rows
                                                                          dataRowColor: MaterialStateColor.resolveWith((states) => Colors.grey), // Set the row color
                                                                          decoration: BoxDecoration(
                                                                            color:
                                                                                Colors.grey,
                                                                            border:
                                                                                Border.all(color: Colors.black, width: 1), // Add a border to the table
                                                                          ),
                                                                          columns: [
                                                                            DataColumn(
                                                                              label: Container(
                                                                                  decoration: const BoxDecoration(
                                                                                    border: Border(
                                                                                      right: BorderSide(
                                                                                        color: Colors.grey,
                                                                                        width: 1.0,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                  padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                                  height: 25,
                                                                                  child: const Center(
                                                                                      child: Text(
                                                                                    '',
                                                                                    style: TextStyle(fontSize: 12),
                                                                                  ))),
                                                                              tooltip: '',
                                                                              // Add custom styling to the table header
                                                                            ),
                                                                            DataColumn(
                                                                              label: Container(
                                                                                  decoration: const BoxDecoration(
                                                                                    //color: Colors.grey,
                                                                                    border: Border(
                                                                                      right: BorderSide(
                                                                                        color: Colors.grey,
                                                                                        width: 1.0,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                  padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                                  height: 25,
                                                                                  child: const Center(
                                                                                      child: Text(
                                                                                    'Modifiers Name',
                                                                                    style: TextStyle(fontSize: 12),
                                                                                  ))),
                                                                              tooltip: 'Modifiers Name',
                                                                              // Add custom styling to the table header
                                                                            ),
                                                                          ],
                                                                          rows: []),
                                                                    ),
                                                                  ),
                                                                ],
                                                              )
                                                            : Column(
                                                                children: [
                                                                  Container(
                                                                    width: MediaQuery.of(context)
                                                                            .size
                                                                            .width *
                                                                        0.64,
                                                                    height: MediaQuery.of(context)
                                                                            .size
                                                                            .height *
                                                                        0.037,
                                                                    color: Colors
                                                                            .grey[
                                                                        600],
                                                                    child: Row(
                                                                      children: [
                                                                        const Text(
                                                                          'Online Provider Rate',
                                                                          style: TextStyle(
                                                                              fontSize: 12,
                                                                              color: Colors.white,
                                                                              fontWeight: FontWeight.w500),
                                                                        ),
                                                                        const Spacer(),
                                                                        Container(
                                                                          padding:
                                                                              EdgeInsets.all(2), // Optional padding
                                                                          color:
                                                                              Colors.blue[50],
                                                                          width:
                                                                              100, // Optional background color
                                                                          child:
                                                                              TextButton(
                                                                            onPressed:
                                                                                () {
                                                                              //  print('Text Button clicked');
                                                                            },
                                                                            child:
                                                                                Text(
                                                                              'Refresh',
                                                                              style: TextStyle(
                                                                                fontSize: 10,
                                                                                color: Colors.blue,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Center(
                                                                    child:
                                                                        Container(
                                                                      height: MediaQuery.sizeOf(context)
                                                                              .height *
                                                                          0.23,
                                                                      width: MediaQuery.sizeOf(context)
                                                                              .width *
                                                                          0.64,
                                                                      child: SingleChildScrollView(
                                                                          scrollDirection: Axis.horizontal,
                                                                          child: DataTable(
                                                                              columnSpacing: 0, // Adjust the spacing between columns
                                                                              headingRowHeight: 25,

                                                                              // Adjust the height of the table header
                                                                              dataRowHeight: 22,
                                                                              headingRowColor: MaterialStateColor.resolveWith((states) => Colors.white), // just the height of data rows
                                                                              dataRowColor: MaterialStateColor.resolveWith((states) => Colors.grey), // Set the row color
                                                                              decoration: BoxDecoration(
                                                                                color: Colors.grey,
                                                                                border: Border.all(color: Colors.black, width: 1), // Add a border to the table
                                                                              ),
                                                                              columns: [
                                                                                // DataColumn(
                                                                                //   label: Container(
                                                                                //       decoration: const BoxDecoration(
                                                                                //         border: Border(
                                                                                //           right: BorderSide(
                                                                                //             color: Colors.grey,
                                                                                //             width: 1.0,
                                                                                //           ),
                                                                                //         ),
                                                                                //       ),
                                                                                //       padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                                //       height: 25,
                                                                                //       child: const Center(
                                                                                //           child: Text(
                                                                                //             '',
                                                                                //             style: TextStyle(fontSize: 12),
                                                                                //           ))),
                                                                                //   tooltip:
                                                                                //   '',
                                                                                //   // Add custom styling to the table header
                                                                                // ),
                                                                                DataColumn(
                                                                                  label: Container(
                                                                                      width: MediaQuery.of(context).size.width * 0.25,
                                                                                      decoration: const BoxDecoration(
                                                                                        //color: Colors.grey,
                                                                                        border: Border(
                                                                                          right: BorderSide(
                                                                                            color: Colors.grey,
                                                                                            width: 1.0,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      //padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                                      height: 25,
                                                                                      child: const Center(
                                                                                          child: Text(
                                                                                        'Provider Name',
                                                                                        style: TextStyle(fontSize: 12),
                                                                                      ))),
                                                                                  tooltip: 'Provider Name',
                                                                                  // Add custom styling to the table header
                                                                                ),
                                                                                DataColumn(
                                                                                  label: Container(
                                                                                      width: MediaQuery.of(context).size.width * 0.25,
                                                                                      decoration: const BoxDecoration(
                                                                                        //color: Colors.grey,
                                                                                        border: Border(
                                                                                          right: BorderSide(
                                                                                            color: Colors.grey,
                                                                                            width: 1.0,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      //  padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
                                                                                      height: 25,
                                                                                      child: const Center(
                                                                                          child: Text(
                                                                                        'Rate',
                                                                                        style: TextStyle(fontSize: 12),
                                                                                      ))),
                                                                                  tooltip: 'Rate',
                                                                                  // Add custom styling to the table header
                                                                                ),
                                                                                if (selectedExtraOptions.length != 0)
                                                                                  ...selectedExtraOptions.map(
                                                                                    (optionName) => DataColumn(
                                                                                      label: Container(
                                                                                        height: 25,
                                                                                        child: Center(
                                                                                          child: Text(
                                                                                            optionName, // option's name as column header
                                                                                            style: const TextStyle(fontSize: 12),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      tooltip: optionName, // optional tooltip
                                                                                    ),
                                                                                  ),
                                                                              ],
                                                                              rows: _buildRows(context, providers))),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        //)
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                  top: 130,
                  left: 77,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _isDropdownOpenNotifier,
                    builder: (context, isDropdownOpen, child) {
                      if (isDropdownOpen) {
                        return Container(
                          width: MediaQuery.of(context).size.width * 0.14,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Colors.grey.shade500, width: 1.0),
                          ),
                          child: Column(
                            children: itemGroupList.map((value) {
                              return InkWell(
                                onTap: () async {
                                  int selectedIndex;

                                  //  _selectedItem = value;
                                  _isDropdownOpenNotifier.value = false;

                                  setState(() {
                                    _selectedItem = value!;
                                    selectedIndex =
                                        itemGroupList.indexOf(_selectedItem);
                                    groupId1 = itemGroupIDList[selectedIndex];
                                  });
                                  try {} catch (e) {
                                    // Default value if the file is not found or there is an error

                                    // Return a default value in case of an error
                                  }

                                  // FindDepartmentID(context);
                                },
                                child: Container(
                                  width: 290,
                                  color: _selectedItem == value
                                      ? Colors.blue
                                      : Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(
                                    value.toUpperCase(),
                                    style: TextStyle(
                                      color: _selectedItem == value
                                          ? Colors.white
                                          : Colors.black,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  )),
            ],
          ),
        );
      },
    );
  }

  showRemoveModal(context, int i) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 500,
            width: 700,
            color: Colors.grey[700],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Elixir POS',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 420,
                            width: 660,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              // border: Border.all(
                              //   color: Colors.grey,
                              //   width: 2.0,
                              // ),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 350,
                                width: 550,

                                // color: Colors.grey[200],
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        (actionMessages[widget.action] != null)
                                            ? Text(
                                                '${actionMessages[widget.action]} ${data[i][getMessageKey(widget.action)]}',
                                                style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              )
                                            : Container()
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Are you',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 60),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: 40,
                                          width: 200,
                                          decoration: BoxDecoration(
                                            color: Colors.black38,
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [
                                                Colors.grey.shade700,
                                                Colors.black
                                              ],
                                              stops: [0.35, 1.0],
                                            ),
                                            //borderRadius: BorderRadius.circular(8.0),
                                          ),

                                          // decoration: BoxDecoration(
                                          //   border: Border.all(
                                          //     color:  Colors.black38,
                                          //     width: 2.0,
                                          //   ),

                                          // ),
                                          child: TextButton(
                                            onPressed: () async {
                                              try {
                                                // TODO: Implement button logic
                                                int i = _selectedRows.first;
                                                handleDelete(context, widget.action, data[i], i);

                                                // if (widget.action ==
                                                //     'Item Groups') {
                                                //   deleteFunction(
                                                //       context,
                                                //       'Group Mst',
                                                //       'Group ID',
                                                //       'Item group is successfully removed',
                                                //       data[i]['Group ID']);
                                                //
                                                //   // ignore: use_build_context_synchronously
                                                // }
                                                // else if (widget.action ==
                                                //     'Item Brands') {
                                                //   deleteFunction(
                                                //       context,
                                                //       'Brand Mst',
                                                //       'Brand ID',
                                                //       'Item brand is successfully removed',
                                                //       data[i]['Brand ID']);
                                                //
                                                //   // ignore: use_build_context_synchronously
                                                // }
                                              } catch (e) {
                                                // Default value if the file is not found or there is an error
                                                // Return a default value in case of an error
                                              }
                                            },
                                            child: const Text(
                                              'OK',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            height: 40,
                                            width: 200,
                                            // color: Colors.grey[200],
                                            decoration: BoxDecoration(
                                              color: Colors.black38,
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.grey.shade700,
                                                  Colors.black
                                                ],
                                                stops: [0.35, 1.0],
                                              ),
                                              //borderRadius: BorderRadius.circular(8.0),
                                            ),

                                            child: TextButton(
                                              onPressed: () {
                                                // TODO: Implement button logic
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text(
                                                'Cancel',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  void handleDelete(BuildContext context, String action, Map<String, dynamic> data, int index) {
    final deleteMap = {
      'Item Groups': {
        'table': 'Group Mst',
        'idColumn': 'Group ID',
        'successMsg': 'Item group is successfully removed',
        'id': data['Group ID'],
      },
      'Item Brands': {
        'table': 'Brand Mst',
        'idColumn': 'Brand ID',
        'successMsg': 'Item brand is successfully removed',
        'id': data['Brand ID'],
      },
      'Bank': {
        'table': 'Bank Mst',
        'idColumn': 'Bank ID',
        'successMsg': 'Bank is successfully removed',
        'id': data['Bank ID'],
      },
      'Taxes': {
        'table': 'Tax Mst',
        'idColumn': 'Tax ID',
        'successMsg': 'Tax is successfully removed',
        'id': data['Tax ID'],
      },
      'Expense Types': {
        'table': 'Expense Mst',
        'idColumn': 'Expense ID',
        'successMsg': 'Expense type is successfully removed',
        'id': data['Expense ID'],
      },
      'Unit of Measurement': {
        'table': 'Unit Mst',
        'idColumn': 'Unit ID',
        'successMsg': 'Unit is successfully removed',
        'id': data['Unit ID'],
      },
      'Items': {
        'table': 'Item Mst',
        'idColumn': 'Item ID',
        'successMsg': 'Item is successfully removed',
        'id': data['Item ID'],
      },
      'Suppliers': {
        'table': 'Supplier Mst',
        'idColumn': 'Supplier ID',
        'successMsg': 'Supplier is successfully removed',
        'id': data['Supplier ID'],
      },
      'Customers': {
        'table': 'Customer Mst',
        'idColumn': 'Customer ID',
        'successMsg': 'Customer is successfully removed',
        'id': data['Customer ID'],
      },
      'Branches': {
        'table': 'Mst Branch',
        'idColumn': 'Branch ID',
        'successMsg': 'Branch is successfully removed',
        'id': data['Branch ID'],
      },
    };

    final details = deleteMap[action];
    if (details != null) {
      deleteFunction(
        context,
        details['table'],
        details['idColumn'],
        details['successMsg'],
        details['id'],
      );
    }
  }

// High-level delete function that you can call from UI code
  String _paramSafeName(String name) =>
      name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');

  Future<void> deleteFunction(
      BuildContext context,
      String tableName,
      String attributeName,
      String successMessage,
      dynamic attributeValue,
      ) async {
    try {
      final safeParam = _paramSafeName(attributeName);

      // Map key must be the *safe* parameter name
      final whereParams = {safeParam: attributeValue};

      // Column name needs [brackets], parameter name needs @safeParam
      final where = '[${attributeName}] = @${safeParam}';

      await databaseService.delete(tableName, where, whereParams);

      _showDeleteModal(context, successMessage);
    } catch (e) {
      debugPrint('Error deleting from $tableName: $e');
      _showDeleteModal(context, 'Delete failed');
    }
  }


  showExtraOptionemoveModal(context, int i) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 500,
            width: 700,
            color: Colors.grey[700],
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Extra Options',
                          style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                              color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 420,
                            width: 660,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 350,
                                width: 550,

                                // color: Colors.grey[200],
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 2.0,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'This will delete the Extra Option ' +
                                              data2[i]['Extra Option Name'],
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Are you',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 60),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: 40,
                                          width: 200,
                                          color: Colors.black38,
                                          // decoration: BoxDecoration(
                                          //   border: Border.all(
                                          //     color:  Colors.black38,
                                          //     width: 2.0,
                                          //   ),

                                          // ),
                                          child: TextButton(
                                            onPressed: () async {
                                              // TODO: Implement button logic

                                              // ignore: use_build_context_synchronously
                                            },
                                            child: const Text(
                                              'OK',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            height: 40,
                                            width: 200,
                                            // color: Colors.grey[200],
                                            color: Colors.black38,

                                            child: TextButton(
                                              onPressed: () {
                                                // TODO: Implement button logic
                                              },
                                              child: const Text(
                                                'Cancel',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  addToComboMap(String comboItem, int quantity, double extraCharge,
      bool defaultSelection) {
    Map<String, dynamic> comboItemMap = {
      'Combo Item': comboItem,
      'Qty': quantity,
      'Extra Charge': extraCharge,
      'Default Selection': defaultSelection,
    };
    setState(() {
      comboItems.add(comboItemMap);
    });
    // _comboItemController.clear();
    // _quantityController.clear();
    // _extraChargeController.clear();
    // defaultSelectionCheckboxValue = false;
  }

  showValidationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: 250,
            width: 350,
            color: Colors.grey[700],
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: Text(
                          'Elixir POS',
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 150,
                            width: 300,
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Connection Error',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 270,
                                        child: Text(
                                          'An error occurred while connecting to the database. Please try again later.',
                                          style: TextStyle(
                                            color: Colors.black87,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        height: 30,
                                        width: 100,
                                        color: Colors.black38,
                                        child: TextButton(
                                          onPressed: () {
                                            // Navigator.push(
                                            //   context,
                                            //   MaterialPageRoute(builder: (context) => const LoginScreen()),
                                            // );
                                            //Navigator.of(context).pop();
                                            Navigator.pop(context);

                                            // TODO: Implement button logic
                                          },
                                          child: const Text(
                                            'OK',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class YourDataTable extends StatelessWidget {
  final List<Map<String, dynamic>> comboItems;

  const YourDataTable({required this.comboItems});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: DataTable(
      columnSpacing: 40, // Adjust the spacing between columns
      headingRowHeight: 25, // Adjust the height of the table header
      headingRowColor: MaterialStateColor.resolveWith(
          (states) => Colors.white), // just the height of data rows
      dataRowColor: MaterialStateColor.resolveWith(
          (states) => Colors.grey), // Set the row color
      // decoration: BoxDecoration(
      //   border: Border.all(
      //       color: Colors.black, width: 2), // Add a border to the table
      // ),
      columns: [
        DataColumn(
          label: Container(
              decoration: const BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
              height: 25,
              child: const Center(
                  child: Text(
                'Combo Item',
                style: TextStyle(fontSize: 12),
              ))),
          tooltip: 'Combo Item',
          // Add custom styling to the table header
        ),
        DataColumn(
          label: Container(
              decoration: const BoxDecoration(
                //color: Colors.grey,
                border: Border(
                  right: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
              height: 25,
              child: const Center(
                  child: Text(
                'Qty',
                style: TextStyle(fontSize: 12),
              ))),
          tooltip: 'Qty',
          // Add custom styling to the table header
        ),
        DataColumn(
          label: Container(
              decoration: const BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
              height: 25,
              child: const Center(
                  child: Text(
                'Extra Charge',
                style: TextStyle(fontSize: 12),
              ))),
          tooltip: 'Extra Charge',
          // Add custom styling to the table header
        ),
        DataColumn(
          label: Container(
              decoration: const BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
              height: 25,
              child: const Center(
                  child: Text(
                'Default Selection',
                style: TextStyle(fontSize: 12),
              ))),
          tooltip: '',
          // Add custom styling to the table header
        ),
        DataColumn(
          label: Container(
              decoration: const BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 4.0, 0.0),
              height: 25,
              child: const Center(
                  child: Text(
                '',
                style: TextStyle(fontSize: 12),
              ))),
          tooltip: '',
          // Add custom styling to the table header
        ),
      ],
      rows: List<DataRow>.generate(
        comboItems.length,
        (index) => DataRow(
          cells: [
            DataCell(Text(comboItems[index]['Combo Item'])),
            DataCell(Text(comboItems[index]['Qty'].toString())),
            DataCell(Text(comboItems[index]['Extra Charge'].toString())),
            DataCell(Text((comboItems[index]['Default Selection'] == true)
                ? 'Yes'
                : 'No')),
            DataCell(Text('')),
          ],
        ),
      ),
    ));
  }
}

class CheckboxList extends StatefulWidget {
  final List<String> printers;
  final List<bool> checkboxValues;
  final Function(List<bool>) onCheckboxChanged;
  CheckboxList({
    required this.printers,
    required this.checkboxValues,
    required this.onCheckboxChanged,
  });
  @override
  _CheckboxListState createState() => _CheckboxListState();
}

class _CheckboxListState extends State<CheckboxList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.printers.length,
      shrinkWrap: true,
      itemExtent: 30,
      itemBuilder: (context, index) {
        return
            // GestureDetector(
            // behavior: HitTestBehavior.opaque,
            // onTap: (){
            //   setState(() {
            //     widget.checkboxValues[index] = !widget.checkboxValues[index];
            //
            //     widget.onCheckboxChanged(widget.checkboxValues);
            //   });
            // },
            // child:
            ListTile(
          title: Text(
            widget.printers[index],
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          ),
          leading: Checkbox(
            value: widget.checkboxValues[index],
            onChanged: (value) {
              setState(() {
                widget.checkboxValues[index] = value!;

                widget.onCheckboxChanged(widget.checkboxValues);
              });
            },
          ),
        );
        //);
      },
    );
  }
}
