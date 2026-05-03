import 'package:flutter/material.dart';
import 'package:toku/components/phrase_item.dart';
import 'package:toku/models/number.dart';

class PhrasePage extends StatelessWidget {
  const PhrasePage({Key? key}) : super(key: key);
  final List<DataModel> phraseList = const [
    DataModel(
        sound: "sounds/phrases/are_you_coming.wav",
        jpName: "Kimasu ka",
        enName: "Are you coming"),
    DataModel(
        sound: "sounds/phrases/dont_forget_to_subscribe.wav",
        jpName: "Chan'neru tōroku o o wasurenaku",
        enName: "Dont forget to subscribe"),
    DataModel(
        sound: "sounds/phrases/how_are_you_feeling.wav",
        jpName: "Go kibun wa ikagadesu ka",
        enName: "How are you feeling"),
    DataModel(
        sound: "sounds/phrases/i_love_anime.wav",
        jpName: "Anime ga daisukidesu",
        enName: "I love anime"),
    DataModel(
        sound: "sounds/phrases/i_love_programming.wav",
        jpName: "Puroguramingu ga daisukidesu",
        enName: "I love programming"),
    DataModel(
        sound: "sounds/phrases/programming_is_easy.wav",
        jpName: "Puroguramingu wa kantandesu",
        enName: "Programming is easy"),
    DataModel(
        sound: "sounds/phrases/what_is_your_name.wav",
        jpName: "Anata no namae wa nandesuka",
        enName: "What is your name"),
    DataModel(
        sound: "sounds/phrases/where_are_you_going.wav",
        jpName: "Dokoheikuno",
        enName: "Where are you going"),
    DataModel(
        sound: "sounds/phrases/yes_im_coming.wav",
        jpName: "Hai, kimasu",
        enName: "Yes, I'm coming"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xffFEF6DB),
        appBar: AppBar(
          title: const Text(
            'Phrases',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xff46322B),
        ),
        body: ListView.builder(
            itemCount: phraseList.length,
            itemBuilder: (context, index) {
              return Phrase(
                  color: Color(0xff50ADC7), number: phraseList[index]);
            }));
  }
}
