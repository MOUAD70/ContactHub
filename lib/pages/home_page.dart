import 'package:contacts_crud/models/contact.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formGlobalKey = GlobalKey<FormState>();

  String _name = "";
  String _contact = "";

  final _nameController = TextEditingController();
  final _contactController = TextEditingController();

  int? selectedIndex;

  List<Contact> contacts = [
    Contact(name: "Amine", contact: "0726392627"),
    Contact(name: "Mounaim", contact: "0625391027"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "ContactHub",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formGlobalKey,
              child: Column(
                children: [
                  // NAME INPUT FIELD
                  TextFormField(
                    controller: _nameController,
                    keyboardType: TextInputType.name,
                    maxLength: 20,
                    decoration: const InputDecoration(
                      label: Text("Enter the name"),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter the name";
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _name = value!;
                    },
                  ),
                  // NUMBER INPUT FIELD
                  TextFormField(
                    controller: _contactController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: const InputDecoration(
                      label: Text("Enter the phone number"),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter the number";
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _contact = value!;
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      FilledButton(
                        onPressed: () {
                          if (_formGlobalKey.currentState!.validate()) {
                            _formGlobalKey.currentState!.save();

                            setState(() {
                              contacts.add(
                                Contact(name: _name, contact: _contact),
                              );
                            });

                            _formGlobalKey.currentState!.reset();
                          }
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text('save contact'),
                      ),
                      FilledButton(
                        onPressed: () {
                          if (_formGlobalKey.currentState!.validate()) {
                            _formGlobalKey.currentState!.save();

                            setState(() {
                              if (selectedIndex != null) {
                                contacts[selectedIndex!] = Contact(
                                  name: _name,
                                  contact: _contact,
                                );
                              }
                            });

                            _formGlobalKey.currentState!.reset();

                            _nameController.clear();
                            _contactController.clear();

                            selectedIndex = null;
                          }
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text('update contact'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            contacts.isEmpty
                ? Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "No Contacts Found",
                      style: TextStyle(
                        color: Colors.red[900],
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                : Expanded(
                    child: ListView.builder(
                      itemCount: contacts.length,
                      itemBuilder: (context, index) => getRow(index),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget getRow(int index) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green,
          child: Text(
            contacts[index].name[0],
            style: TextStyle(color: Colors.white),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              contacts[index].name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              contacts[index].contact,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
        trailing: SizedBox(
          width: 70,
          child: Row(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    selectedIndex = index;

                    _nameController.text = contacts[index].name;
                    _contactController.text = contacts[index].contact;
                  });
                },
                child: Icon(Icons.edit),
              ),
              SizedBox(width: 15),
              InkWell(
                onTap: () {
                  setState(() {
                    contacts.removeAt(index);
                    if (selectedIndex == index) {
                      selectedIndex = null;
                    }
                  });
                },
                child: Icon(Icons.delete),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
