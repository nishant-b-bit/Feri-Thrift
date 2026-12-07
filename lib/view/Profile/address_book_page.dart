import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/address.dart';
import '../../services/address_service.dart';

class AddressBookPage extends StatelessWidget {
  final bool selectMode;
  const AddressBookPage({super.key, this.selectMode = false});

  @override
  Widget build(BuildContext context) {
    final Color green = const Color(0xFF15583F);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAF3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAF3),
        elevation: 0,
        title: const Text('My Addresses', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListenableBuilder(
        listenable: AddressService.instance,
        builder: (context, child) {
          final addresses = AddressService.instance.addresses;

          if (addresses.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_off_outlined, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  const Text('No saved addresses yet', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Add one to make checkout faster.', style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: addresses.length,
            itemBuilder: (context, index) {
              final address = addresses[index];
              return _AddressCard(
                address: address,
                onTap: selectMode ? () => Navigator.pop(context, address) : null,
                onSetDefault: () => AddressService.instance.setDefault(address.id),
                onEdit: () => _showAddressSheet(context, existing: address),
                onDelete: () => _confirmDelete(context, address),
              );
            },
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SizedBox(
          width: double.infinity, height: 55,
          child: ElevatedButton.icon(
            onPressed: () => _showAddressSheet(context),
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text('Add new address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(backgroundColor: green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
          ),
        ),
      ),
    );
  }

  // --- DELETE DIALOG ---
  void _confirmDelete(BuildContext context, Address address) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete this address?', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text(address.oneLine),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel', style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            onPressed: () => Navigator.pop(c, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade50, foregroundColor: Colors.red, elevation: 0),
            child: const Text('Delete', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (result == true) {
      AddressService.instance.delete(address.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Address deleted')));
      }
    }
  }

  // --- FORM BOTTOM SHEET ---
  void _showAddressSheet(BuildContext context, {Address? existing}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AddressFormSheet(existing: existing),
    );
  }
}

// ==========================================
// PRIVATE WIDGETS (Inside the same file)
// ==========================================

class _AddressCard extends StatelessWidget {
  final Address address;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;
  final VoidCallback? onTap;

  const _AddressCard({
    required this.address, required this.onEdit, required this.onDelete, required this.onSetDefault, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color green = const Color(0xFF15583F);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: address.isDefault ? green : Colors.transparent, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(address.fullName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                if (address.isDefault)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text('Default', style: TextStyle(color: green, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(address.phone, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
            const SizedBox(height: 8),
            Text(address.oneLine, style: TextStyle(color: Colors.grey.shade800, fontSize: 13, height: 1.4)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, size: 20, color: Colors.grey),
                  onSelected: (val) {
                    if (val == 'default') onSetDefault();
                    if (val == 'edit') onEdit();
                    if (val == 'delete') onDelete();
                  },
                  itemBuilder: (context) => [
                    if (!address.isDefault)
                      const PopupMenuItem(value: 'default', child: Text('Set as default')),
                    const PopupMenuItem(value: 'edit', child: Text('Edit')),
                    const PopupMenuItem(value: 'delete', child: Text('Delete', style: TextStyle(color: Colors.red))),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _AddressFormSheet extends StatefulWidget {
  final Address? existing;
  const _AddressFormSheet({this.existing});

  @override
  State<_AddressFormSheet> createState() => _AddressFormSheetState();
}

class _AddressFormSheetState extends State<_AddressFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final Color green = const Color(0xFF15583F);

  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;
  late TextEditingController _landmarkController;

  String _selectedCity = 'Kathmandu';
  bool _isDefault = false;

  final List<String> _cities = ['Kathmandu', 'Lalitpur', 'Bhaktapur', 'Pokhara', 'Other'];

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _nameController = TextEditingController(text: ex?.fullName ?? '');
    _phoneController = TextEditingController(text: ex?.phone ?? '');
    _streetController = TextEditingController(text: ex?.street ?? '');
    _landmarkController = TextEditingController(text: ex?.landmark ?? '');
    if (ex != null) {
      _selectedCity = ex.city;
      _isDefault = ex.isDefault;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _landmarkController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final service = AddressService.instance;
      final isEdit = widget.existing != null;

      final newAddress = Address(
        id: isEdit ? widget.existing!.id : service.newId(),
        fullName: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        city: _selectedCity,
        street: _streetController.text.trim(),
        landmark: _landmarkController.text.trim(),
        isDefault: _isDefault,
      );

      if (isEdit) service.update(newAddress);
      else service.add(newAddress);

      Navigator.pop(context); // Close sheet
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Address saved')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
        color: Color(0xFFFAFAF3),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            height: 4, width: 40,
            decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              widget.existing == null ? 'Add address' : 'Edit address',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  children: [
                    _buildField(_nameController, 'Full Name', 'Full name is required'),
                    const SizedBox(height: 16),
                    _buildField(
                      _phoneController, 'Phone Number', 'Phone number is required',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) return 'Phone number is required';
                        if (val.length != 10 || !(val.startsWith('97') || val.startsWith('98'))) {
                          return 'Enter a valid 10-digit mobile number (starts with 97 or 98)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedCity,
                      decoration: InputDecoration(
                        labelText: 'City', filled: true, fillColor: Colors.white,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      ),
                      items: _cities.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                      onChanged: (val) => setState(() => _selectedCity = val!),
                      validator: (val) => val == null || val.isEmpty ? 'City is required' : null,
                    ),
                    const SizedBox(height: 16),
                    _buildField(_streetController, 'Street / Area', 'Street is required'),
                    const SizedBox(height: 16),
                    _buildField(_landmarkController, 'Landmark (Optional)', '', hint: 'e.g. Near the temple'),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text('Set as default address', style: TextStyle(fontSize: 14)),
                      value: _isDefault, activeColor: green,
                      onChanged: (val) => setState(() => _isDefault = val),
                      contentPadding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity, height: 55,
                      child: ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(backgroundColor: green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                        child: const Text('Save Address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(
      TextEditingController controller, String label, String emptyError, {
        TextInputType? keyboardType, List<TextInputFormatter>? inputFormatters, String? hint, String? Function(String?)? validator,
      }) {
    return TextFormField(
      controller: controller, keyboardType: keyboardType, inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label, hintText: hint, filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
      validator: validator ?? (val) {
        if (emptyError.isEmpty) return null;
        if (val == null || val.trim().isEmpty) return emptyError;
        return null;
      },
    );
  }
}