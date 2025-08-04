import "package:flutter/material.dart";
import "package:meme_app/controller/fetchMeme.dart";
import "package:meme_app/controller/saveMemedata.dart";
import 'package:meme_app/view/ExitScreen.dart';

class Mainscreen extends StatefulWidget {
  Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  String ImgUrl = "";
  int? memeNo;
  bool isLoading = true;
  int targetMemeNo = 100;
  bool isTargetReached = false;

  @override
  void initState() {
    super.initState();
    GetInitMemeNo();
    UpdateImg();
  }

  GetInitMemeNo() async {
    memeNo = await saveMemedata.getMemeNo() ?? 0;
    setState(() {});
  }

  void UpdateImg() async {
    String getImgUrl = await FetchMeme.fetchNewMeme();

    setState(() {
      ImgUrl = getImgUrl;
      isLoading = false;
    });

    if (!isTargetReached && memeNo! > targetMemeNo) {
      isTargetReached = true;
      showTargetReachedDialog();
    } else if (isTargetReached && (memeNo! - targetMemeNo) % 20 == 0) {
      showReminderDialog();
    }
  }

  void showTargetReachedDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF0F8FF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          "Target Reached!",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        content: Text(
          "You've Seen $targetMemeNo Memes. Time For A Break!",
          style: const TextStyle(
            fontSize: 18,
            color: Color.fromARGB(255, 8, 112, 160),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Color(0xFF0D47A1),
            ),
            child: const Text("Continue"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);

              await saveMemedata.saveMemeNo(0);
              setState(() {
                memeNo = 0;
              });

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ExitScreen()),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Color(0xFF0D47A1),
            ),
            child: const Text("Exit"),
          ),
        ],
      ),
    );
  }

  void showReminderDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF0F8FF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          "Reminder",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        content: Text(
          "You've Watched $memeNo Memes. Take A Short Break!",
          style: const TextStyle(
            fontSize: 18,
            color: Color.fromARGB(255, 8, 112, 160),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Color(0xFF0D47A1),
            ),
            child: const Text("Continue"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);

              await saveMemedata.saveMemeNo(0);
              setState(() {
                memeNo = 0;
              });

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ExitScreen()),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Color(0xFF0D47A1),
            ),
            child: const Text("Exit"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: screenHeight * 0.05),
                Text("Meme #${memeNo.toString()}",
                    style: TextStyle(
                        fontSize: screenWidth * 0.1, fontWeight: FontWeight.bold)),
                SizedBox(height: screenHeight * 0.03),
                Text("Target #${targetMemeNo.toString()}",
                    style: TextStyle(
                      fontSize: screenWidth * 0.06,
                    )),
                SizedBox(height: screenHeight * 0.02),
                isLoading
                    ? Container(
                        height: screenHeight * 0.45,
                        width: screenWidth * 0.9,
                        child: Center(
                            child: SizedBox(
                                height: 50,
                                width: 50,
                                child: CircularProgressIndicator())),
                      )
                    : Container(
                        height: screenHeight * 0.45,
                        width: screenWidth * 0.9,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 2),
                          borderRadius: BorderRadius.circular(15.5),
                          image: DecorationImage(
                            image: NetworkImage(ImgUrl),
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                SizedBox(height: screenHeight * 0.045),
                ElevatedButton(
                    onPressed: () async {
                      await saveMemedata.saveMemeNo(memeNo! + 1);
                      GetInitMemeNo();
                      UpdateImg();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: EdgeInsets.symmetric(horizontal:screenWidth * 0.08, vertical: screenHeight * 0.015),
                    ),
                    child: Text(
                      "More Fun !",
                      style: TextStyle(fontSize: screenWidth * 0.06, color: Colors.white),
                    )),
                SizedBox(height:  screenHeight * 0.055),
                Text("APP CREATED BY",
                    style: TextStyle(fontSize: screenWidth * 0.05, fontWeight: FontWeight.bold)),
                Text("PRATHAMESH GURAV",
                    style: TextStyle(fontSize: screenWidth * 0.052, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
