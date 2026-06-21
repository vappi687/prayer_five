import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> addprayer(
  String prayer,
  String description,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("prayers").add({
      "prayer": prayer,
      "description": description,
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Prayer added succesfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Stream<QuerySnapshot> getprayer() {
  return FirebaseFirestore.instance.collection("prayers").snapshots();
}

Future<void> editprayer(
  String prayer,
  String description,
  BuildContext context,
  String id
) async {
  try {
    await FirebaseFirestore.instance.collection("prayers").doc(id).update({
      "prayer": prayer,
      "description": description,
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Edited Succesfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
Future<void>deleteprayer(String id,context)async
{
  await FirebaseFirestore.instance.collection("prayers").doc(id).delete();
    ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text("Deleted Succesfully"),));


}