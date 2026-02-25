import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class AppForm extends StatefulWidget {
  final GlobalKey<FormState> formkey;
  final TextEditingController nisController,
      namaController,
      tpController,
      tgController,
      kelaminController,
      agamaController,
      alamatController;

  const AppForm({
    super.key,
    required this.formkey,
    required this.nisController,
    required this.namaController,
    required this.tpController,
    required this.tgController,
    required this.kelaminController,
    required this.agamaController,
    required this.alamatController,
  });

  @override
  AppFormState createState() => AppFormState();
}

class AppFormState extends State<AppForm> {
  final _status = ["Laki-laki", "Perempuan"];
  final List<String> items = [
    "Islam",
    "Katholik",
    "Protestan",
    "Hindu",
    "Budha",
    "Khonghucu",
    "Kepercayaan",
  ];

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: Colors.white.withOpacity(0.4),
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formkey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionLabel('Data Akademik'),
          txtNis(),
          const SizedBox(height: 14),
          txtNama(),
          const SizedBox(height: 24),
          _sectionLabel('Data Kelahiran'),
          txtTempat(),
          const SizedBox(height: 14),
          txtTanggal(),
          const SizedBox(height: 24),
          _sectionLabel('Data Personal'),
          tbKelamin(),
          const SizedBox(height: 14),
          tbAgama(),
          const SizedBox(height: 14),
          tbAlamat(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget txtNis() {
    return TextFormField(
      controller: widget.nisController,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "NIS",
        hintText: "Nomor Induk Siswa",
        hintStyle: const TextStyle(color: Color(0xFF4A4A6A)),
        prefixIcon: const Icon(Icons.badge_rounded),
      ),
      validator: (value) {
        if (value!.isEmpty) return 'NIS tidak boleh kosong';
        return null;
      },
    );
  }

  Widget txtNama() {
    return TextFormField(
      controller: widget.namaController,
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.words,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Nama Lengkap",
        hintText: "Masukkan nama lengkap",
        hintStyle: const TextStyle(color: Color(0xFF4A4A6A)),
        prefixIcon: const Icon(Icons.person_rounded),
      ),
      validator: (value) {
        if (value!.isEmpty) return 'Nama tidak boleh kosong';
        return null;
      },
    );
  }

  Widget txtTempat() {
    return TextFormField(
      controller: widget.tpController,
      keyboardType: TextInputType.text,
      textCapitalization: TextCapitalization.words,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Tempat Lahir",
        hintText: "Kota kelahiran",
        hintStyle: const TextStyle(color: Color(0xFF4A4A6A)),
        prefixIcon: const Icon(Icons.location_city_rounded),
      ),
      validator: (value) {
        if (value!.isEmpty) return 'Tempat lahir tidak boleh kosong';
        return null;
      },
    );
  }

  Widget txtTanggal() {
    return TextFormField(
      readOnly: true,
      controller: widget.tgController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.calendar_month_rounded),
        labelText: 'Tanggal Lahir',
        hintText: 'Pilih tanggal lahir',
        hintStyle: const TextStyle(color: Color(0xFF4A4A6A)),
        suffixIcon: const Icon(
          Icons.arrow_drop_down_rounded,
          color: Color(0xFF9E9EBE),
        ),
      ),
      onTap: () async {
        await showDatePicker(
          context: context,
          initialDate: widget.tgController.text.isNotEmpty
              ? DateTime.tryParse(widget.tgController.text) ?? DateTime.now()
              : DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.dark(
                  primary: Color(0xFF6C63FF),
                  surface: Color(0xFF1E1E2E),
                ),
              ),
              child: child!,
            );
          },
        ).then((tglahir) {
          if (tglahir != null) {
            widget.tgController.text = DateFormat('yyyy-MM-dd').format(tglahir);
          }
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty)
          return 'Tanggal lahir tidak boleh kosong';
        return null;
      },
    );
  }

  Widget tbKelamin() {
    return DropdownButtonFormField<String>(
      dropdownColor: const Color(0xFF2A2A3E),
      style: const TextStyle(color: Colors.white),
      decoration: const InputDecoration(
        labelText: 'Jenis Kelamin',
        prefixIcon: Icon(Icons.wc_rounded),
      ),
      initialValue:
          widget.kelaminController.text.isNotEmpty &&
              _status.contains(widget.kelaminController.text)
          ? widget.kelaminController.text
          : null,
      hint: const Text(
        'Pilih jenis kelamin',
        style: TextStyle(color: Color(0xFF4A4A6A)),
      ),
      onChanged: (String? newValue) {
        setState(() {
          widget.kelaminController.text = newValue!;
        });
      },
      validator: (String? value) {
        if (value == null || value.isEmpty) return 'Pilih jenis kelamin';
        return null;
      },
      items: _status.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Row(
            children: [
              Icon(
                value == 'Laki-laki'
                    ? Icons.male_rounded
                    : Icons.female_rounded,
                color: value == 'Laki-laki'
                    ? const Color(0xFF56CCF2)
                    : const Color(0xFFFF6584),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(value),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget tbAgama() {
    return DropdownButtonFormField2<String>(
      isExpanded: true,
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color(0xFF2A2A3E),
        ),
      ),
      decoration: const InputDecoration(
        labelText: 'Agama',
        prefixIcon: Icon(Icons.self_improvement_rounded),
        contentPadding: EdgeInsets.symmetric(vertical: 16),
      ),
      style: const TextStyle(color: Colors.white),
      value:
          widget.agamaController.text.isNotEmpty &&
              items.contains(widget.agamaController.text)
          ? widget.agamaController.text
          : null,
      hint: const Text(
        'Pilih agama',
        style: TextStyle(fontSize: 14, color: Color(0xFF4A4A6A)),
      ),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 14)),
            ),
          )
          .toList(),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Pilih agama';
        return null;
      },
      onChanged: (value) {
        setState(() {
          widget.agamaController.text = value.toString();
        });
      },
      onSaved: (value) {
        if (value != null) {
          widget.agamaController.text = value.toString();
        }
      },
      buttonStyleData: const ButtonStyleData(
        padding: EdgeInsets.only(right: 8),
      ),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.arrow_drop_down_rounded, color: Color(0xFF9E9EBE)),
        iconSize: 24,
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }

  Widget tbAlamat() {
    return TextFormField(
      controller: widget.alamatController,
      keyboardType: TextInputType.streetAddress,
      textCapitalization: TextCapitalization.sentences,
      maxLines: 3,
      minLines: 1,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: 'Alamat',
        hintText: 'Masukkan alamat lengkap',
        hintStyle: const TextStyle(color: Color(0xFF4A4A6A)),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(bottom: 40),
          child: Icon(Icons.home_rounded),
        ),
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if (value!.isEmpty) return 'Alamat tidak boleh kosong';
        return null;
      },
    );
  }
}
