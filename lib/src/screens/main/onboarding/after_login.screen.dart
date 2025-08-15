import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/screens/main/main.screen.dart';
import 'package:invest_cal/src/widgets/icon_logo.dart';

class AfterLoginScreen extends StatefulWidget {
  const AfterLoginScreen({super.key});

  @override
  State<AfterLoginScreen> createState() => _AfterLoginScreenState();
}

class _AfterLoginScreenState extends State<AfterLoginScreen> {
  int currentStep = 1;

  @override
  Widget build(BuildContext context) {
    var childrens = {
      1: _Step1(),
      2: _Step2(),
      3: _Step3(),
      4: _Step4(),
      5: _Step5(),
    };

    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      appBar: SAppBar(
        bottom: Container(
          color: onSurface.withAlpha(50),
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: currentStep / childrens.length,
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: Constant.gradientRed),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Opacity(
            opacity: currentStep > 1 ? 1 : 0,
            child: SIconButton(
              child: Icon(Icons.arrow_back_ios_new_rounded),
              onTap: () {
                setState(() {
                  currentStep--;
                });
              },
            ),
          ),
          SizedBox(height: Spacing.large * 2),
          Align(
            alignment: Alignment.center,
            child: Container(
              constraints: BoxConstraints(maxWidth: 400),
              padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
              alignment: Alignment.center,
              child: childrens[currentStep],
            ),
          ),
          SizedBox(height: Spacing.large * 2),
          Align(
            alignment: Alignment.center,
            child: Container(
              constraints: BoxConstraints(maxWidth: 400),
              padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
              child: SizedBox(
                width: double.infinity,
                child: SButton(
                  // disabled: true,
                  bgGradient: LinearGradient(colors: Constant.gradientRed),
                  rounded: true,
                  size: SSize.large,
                  onTap: () {
                    if (currentStep == 5) {
                      Get.offAll(
                        () => MainScreen(),
                        // duration: Duration(milliseconds: 0),
                      );
                    } else {
                      setState(() {
                        currentStep++;
                      });
                    }
                  },
                  child: Text(
                    currentStep == 5
                        ? "Get started".toUpperCase()
                        : "Continue".toUpperCase(),
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Step5 extends StatelessWidget {
  const _Step5({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconLogo(size: 50),
        SizedBox(height: Spacing.medium),
        Text(
          "Welcome to LoveJournal",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: Spacing.small),
        Text(
          "Something about love journal",
          style: TextStyle(fontSize: 16, color: onSurface.withAlpha(128)),
        ),
        SizedBox(height: Spacing.large * 2),
        Column(
          spacing: Spacing.medium,
          children: [
            _FeatureItem(
              title: "Private social network",
              description:
                  "You can share your love story with your partner and let them know how you met and fell in love.",
            ),
            _FeatureItem(
              title: "Travel journal",
              description:
                  "Store your travel memories and share them with your partner.",
            ),
            _FeatureItem(
              title: "Safe and secure",
              description: "Your data is encrypted and stored securely.",
            ),
          ],
        ),
      ],
    );
  }
}

class _FeatureItem extends StatelessWidget {
  const _FeatureItem({
    super.key,
    required this.title,
    required this.description,
  });
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Spacing.small,
        children: [
          Row(
            children: [
              Icon(CupertinoIcons.check_mark, color: Constant.gradientRed[0]),
              SizedBox(width: Spacing.small),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          Text(
            description,
            style: TextStyle(fontSize: 16, color: onSurface.withAlpha(128)),
          ),
        ],
      ),
    );
  }
}

class _Step4 extends StatelessWidget {
  const _Step4({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Add avatar",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
        ),
        Text(
          "Upload your avatar to personalize your profile.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: onSurface.withAlpha(128)),
        ),
        SizedBox(height: Spacing.large * 2),
        Container(
          alignment: Alignment.center,
          child: SAvatar(
            size: 150,
            url: "assets/images/avatar-default-female.jpg",
            action: SIconButton(
              bgColor: onSurface,
              child: Icon(
                Icons.camera_alt_outlined,
                color: Constant.gradientRed[0],
              ),
              onTap: () {},
            ),
          ),
        ),
        SizedBox(height: Spacing.medium),
      ],
    );
  }
}

class _Step3 extends StatefulWidget {
  const _Step3({super.key});

  @override
  State<_Step3> createState() => _Step3State();
}

class _Step3State extends State<_Step3> {
  int? selected;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "I am a",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: Spacing.large * 2),
        GestureDetector(
          onTap: () {
            setState(() {
              selected = 0;
            });
          },
          child: _Radio(text: "Woman", isSelected: selected == 0),
        ),
        SizedBox(height: Spacing.small),
        GestureDetector(
          onTap: () {
            setState(() {
              selected = 1;
            });
          },
          child: _Radio(text: "Man", isSelected: selected == 1),
        ),
        SizedBox(height: Spacing.medium),
        Opacity(
          opacity: 0,
          child: Text(
            "This is how your partner will see you and you can change it later.",
            style: TextStyle(fontSize: 16, color: onSurface.withAlpha(128)),
          ),
        ),
      ],
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({super.key, this.isSelected = false, required this.text});
  final bool isSelected;
  final String text;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(2),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: isSelected ? null : onSurface.withAlpha(30),
        gradient: isSelected
            ? LinearGradient(colors: Constant.gradientRed)
            : null,
        // border: Border.all(color: onSurface.withAlpha(30), width: 2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Container(
        // width: double.infinity,
        // alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: Spacing.xSmall),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 30,
            color: isSelected
                ? Constant.gradientRed[0]
                : onSurface.withAlpha(100),
            fontWeight: FontWeight.w300,
          ),
        ),
      ),
    );
  }
}

class _Step2 extends StatefulWidget {
  const _Step2({super.key});

  @override
  State<_Step2> createState() => _Step2State();
}

class _Step2State extends State<_Step2> {
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    focusNode.addListener(() async {
      if (focusNode.hasFocus) {
        await Cupertino.showDatePicker(
          context: context,
          onDateTimeChanged: (DateTime date) {
            print(date);
          },
        );
        focusNode.unfocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "My \nbirthday is",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: Spacing.large * 2),
        Container(
          child: TextField(
            autofocus: true,
            focusNode: focusNode,
            style: TextStyle(fontSize: 30),
            decoration: InputDecoration(
              isDense: true,
              hintText: "DD/MM/YYYY",
              hintStyle: TextStyle(color: onSurface.withAlpha(50)),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: onSurface.withAlpha(30)),
              ),
            ),
          ),
        ),
        SizedBox(height: Spacing.medium),
        Text(
          "Your age will be calculated based on your birthday.",
          style: TextStyle(fontSize: 16, color: onSurface.withAlpha(128)),
        ),
      ],
    );
  }
}

class _Step1 extends StatelessWidget {
  const _Step1({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Let’s get to \nknow you",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: Spacing.large * 2),
        Container(
          child: TextField(
            autofocus: true,
            style: TextStyle(fontSize: 30),
            decoration: InputDecoration(
              isDense: true,
              hintText: "Enter your name",
              hintStyle: TextStyle(color: onSurface.withAlpha(50)),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: onSurface.withAlpha(30)),
              ),
            ),
          ),
        ),
        SizedBox(height: Spacing.medium),
        Text(
          "This is how your partner will see you and you can change it later.",
          style: TextStyle(fontSize: 16, color: onSurface.withAlpha(128)),
        ),
      ],
    );
  }
}

class FadeInUp extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double fromY;

  const FadeInUp({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 300),
    this.fromY = 30.0,
  });

  @override
  State<FadeInUp> createState() => _FadeInUpState();
}

class _FadeInUpState extends State<FadeInUp>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _offsetAnimation = Tween<Offset>(
      begin: Offset(0, widget.fromY / 100), // ví dụ: 30px => 0.3
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _opacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: SlideTransition(position: _offsetAnimation, child: widget.child),
    );
  }
}
