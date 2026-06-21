import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:prayer_five/service_prayer.dart';

class Prayer extends StatefulWidget {
  @override
  State<Prayer> createState() => _PrayerState();
}

class _PrayerState extends State<Prayer> {
  final formkey = GlobalKey<FormState>();

  TextEditingController prayercontroller = TextEditingController();

  TextEditingController descriptioncontroller = TextEditingController();

  void editbox(DocumentSnapshot doc){
    prayercontroller.text=doc["prayer"];
    descriptioncontroller.text=doc["description"];
    showModalBottomSheet(context: context, builder: (context) {
      return Form(key: formkey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Edit Prayer",style: TextStyle( color: const Color.fromARGB(255, 2, 76, 5),
            fontWeight: FontWeight.bold,
            fontSize: 15,),),
              const SizedBox(height: 30),
          
                            TextFormField(
                              minLines: 1,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Prayer feild is empty";
                                } else {
                                  return null;
                                }
                              },
                              controller: prayercontroller,
                              decoration: InputDecoration(
                                labelText: "Name of Prayer",
                                labelStyle: TextStyle(
                                  color: const Color.fromARGB(255, 2, 76, 5),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
          
                            TextFormField(
                               minLines: 1,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Description feild is empty ";
                                } else {
                                  return null;
                                }
                              },
                              controller: descriptioncontroller,
                              decoration: InputDecoration(
                                labelText: "Description",
                                labelStyle: TextStyle(
                                  color: const Color.fromARGB(255, 2, 76, 5),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide(
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                            ElevatedButton(
                              onPressed: () async {
                                if (formkey.currentState!.validate()) {
                                  await editprayer(
                                    prayercontroller.text,
                                    descriptioncontroller.text,
                                    context,
                                    doc.id
                                  );
                                  prayercontroller.clear();
                                  descriptioncontroller.clear();
                                  Navigator.pop(context);
                                }
                              },
                              child: Text(
                                "Submit",
                                style: TextStyle(color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  2,
                                  76,
                                  5,
                                ),
                                foregroundColor: const Color.fromARGB(
                                  255,
                                  101,
                                  192,
                                  113,
                                ),
                              ),
                            ),
              
            ],
          
          ),
        ),
      ),);
      
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appbar
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 2, 76, 5),
        title: Text(
          "Prayers - صلاة",
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontWeight: FontWeight.w400,
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ), //appbar
      body: StreamBuilder(
        stream: getprayer(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: Text("No Prayers added"));
          }
          final data = snapshot.data!.docs;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final prayer = data[index];
              return Padding(
                padding: const EdgeInsets.all(3.0),
                child: GestureDetector(
                  child: ListTile(
                    tileColor: const Color.fromARGB(255, 229, 231, 232),
                  
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    title: Center(child: Text(data[index]["prayer"],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17,color: const Color.fromARGB(255, 2, 76, 5)),)),
                    subtitle: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                  
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "▶ ",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Expanded(child: Text(data[index]["description"],softWrap: true,)),
                          ],
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        deleteprayer(data[index].id, context);
                      },
                      icon: Icon(Icons.close),
                    ),
                    
                    
                  ),
                  onTap: () {
                    editbox(prayer);
                    
                  },
                ),
              );
            },
          );
        },
      ),
      //floatingbutton
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color.fromARGB(255, 2, 76, 5),
        foregroundColor: const Color.fromARGB(255, 96, 196, 98),

        onPressed: () {
          showDialog(
            context: context,

            builder: (context) {
              return SingleChildScrollView(
                child: AlertDialog(
                  title: Text(
                    "Add Prayer/Duas",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 2, 76, 5),
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  content: Form(
                    key: formkey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        const SizedBox(height: 30),

                        TextFormField(
                           minLines: 1,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Prayer feild is empty";
                            } else {
                              return null;
                            }
                          },
                          controller: prayercontroller,
                          decoration: InputDecoration(
                            labelText: "Name of Prayer",
                            labelStyle: TextStyle(
                              color: const Color.fromARGB(255, 2, 76, 5),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),

                        TextFormField(
                           minLines: 1,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Description feild is empty ";
                            } else {
                              return null;
                            }
                          },
                          controller: descriptioncontroller,
                          decoration: InputDecoration(
                            labelText: "Description",
                            labelStyle: TextStyle(
                              color: const Color.fromARGB(255, 2, 76, 5),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: () async {
                            if (formkey.currentState!.validate()) {
                              await addprayer(
                                prayercontroller.text,
                                descriptioncontroller.text,
                                context,
                              );
                              prayercontroller.clear();
                              descriptioncontroller.clear();
                              Navigator.pop(context);
                            }
                          },
                          child: Text(
                            "Submit",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              2,
                              76,
                              5,
                            ),
                            foregroundColor: const Color.fromARGB(
                              255,
                              101,
                              192,
                              113,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: const Color.fromARGB(255, 48, 118, 51),
                      ),
                      onPressed: () {
                        prayercontroller.clear();
                        descriptioncontroller.clear();

                        Navigator.pop(context);
                      },
                      child: Text(
                        "Close",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 2, 76, 5),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
        label: Icon(Icons.add, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),

      //floatingbutton
    );
  }
}
