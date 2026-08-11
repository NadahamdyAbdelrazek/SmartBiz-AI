import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

const Color _purple = Color(0xFF5B36F2);
const Color _ink = Color(0xFF17172A);
const Color _muted = Color(0xFF77798A);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartBiz',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: _purple),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const VerifyCodeScreen(),
    );
  }
}

class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _screenAppBar(context, 'Verify Code'),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 20, 26, 18),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 14),
                      const _VerifyIllustration(),
                      const SizedBox(height: 28),
                      const Text(
                        'Enter Verification Code',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _ink,
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        "We've sent a 6-digit code to",
                        style: TextStyle(
                          color: _muted,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                      const Text(
                        '+966 5xxxxxxxx',
                        style: TextStyle(
                          color: _ink,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 34),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _CodeBox('2'),
                          _CodeBox('4'),
                          _CodeBox('7'),
                          _CodeBox('1'),
                          _CodeBox('6'),
                          _CodeBox('-'),
                        ],
                      ),
                      const SizedBox(height: 42),
                      const Text.rich(
                        TextSpan(
                          text: 'Resend code in  ',
                          style: TextStyle(color: _muted, fontSize: 14),
                          children: [
                            TextSpan(
                              text: '00:45',
                              style: TextStyle(
                                color: _purple,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _GradientButton(
                label: 'Verify Code',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const CreatePasswordScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({super.key});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  bool _hidePassword = true;
  bool _hideConfirmation = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _screenAppBar(context, 'Create Password'),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 14, 26, 18),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(child: _PasswordIllustration()),
                      const SizedBox(height: 20),
                      const Center(
                        child: Text(
                          'Create a Strong Password',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _ink,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 13),
                      const Text(
                        'Your password must include:',
                        style: TextStyle(color: _muted, fontSize: 14),
                      ),
                      const SizedBox(height: 10),
                      const _PasswordRule('At least 8 characters'),
                      const _PasswordRule('One uppercase letter (A-Z)'),
                      const _PasswordRule('One number (0-9)'),
                      const _PasswordRule('One special character'),
                      const SizedBox(height: 22),
                      _PasswordField(
                        label: 'Password',
                        hint: 'Enter your password',
                        obscureText: _hidePassword,
                        onToggleVisibility: () {
                          setState(() => _hidePassword = !_hidePassword);
                        },
                      ),
                      const SizedBox(height: 15),
                      _PasswordField(
                        label: 'Confirm Password',
                        hint: 'Confirm your password',
                        obscureText: _hideConfirmation,
                        onToggleVisibility: () {
                          setState(
                            () => _hideConfirmation = !_hideConfirmation,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              _GradientButton(label: 'Complete', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

PreferredSizeWidget _screenAppBar(BuildContext context, String title) {
  return AppBar(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: true,
    toolbarHeight: 70,
    leadingWidth: 64,
    leading: IconButton(
      onPressed: () {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      icon: const Icon(Icons.arrow_back, color: _ink, size: 25),
    ),
    title: Text(
      title,
      style: const TextStyle(
        color: _ink,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    ),
    bottom: const PreferredSize(
      preferredSize: Size.fromHeight(1),
      child: Divider(height: 1, color: Color(0xFFECECF2)),
    ),
  );
}

class _CodeBox extends StatelessWidget {
  const _CodeBox(this.value);

  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD8DAE4)),
        borderRadius: BorderRadius.circular(7),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        value,
        style: const TextStyle(
          color: _ink,
          fontSize: 21,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _PasswordRule extends StatelessWidget {
  const _PasswordRule(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: _ink, fontSize: 14),
            ),
          ),
          Container(
            width: 18,
            height: 18,
            decoration: const BoxDecoration(
              color: Color(0xFFE6F6EB),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 14, color: Color(0xFF39A85A)),
          ),
        ],
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.label,
    required this.hint,
    required this.obscureText,
    required this.onToggleVisibility,
  });

  final String label;
  final String hint;
  final bool obscureText;
  final VoidCallback onToggleVisibility;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: _ink,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 52,
          child: TextField(
            obscureText: obscureText,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: Color(0xFF9B9EAE),
                fontSize: 13,
              ),
              prefixIcon: const Icon(
                Icons.lock_outline,
                color: Color(0xFF74798B),
                size: 20,
              ),
              suffixIcon: IconButton(
                onPressed: onToggleVisibility,
                icon: Icon(
                  obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: const Color(0xFF74798B),
                  size: 21,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFD9DAE3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: _purple, width: 1.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GradientButton extends StatelessWidget {
  const _GradientButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4B2DEA), Color(0xFF7138F5)],
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0x305B36F2),
              blurRadius: 12,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(8),
            child: Center(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VerifyIllustration extends StatelessWidget {
  const _VerifyIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 122,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: 24,
            top: 4,
            child: Container(
              width: 58,
              height: 98,
              decoration: BoxDecoration(
                border: Border.all(color: _purple, width: 4),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Positioned(
            left: 27,
            top: 33,
            child: ClipPath(
              clipper: _ShieldClipper(),
              child: Container(
                width: 65,
                height: 76,
                color: const Color(0xFF5633EA),
                child: const Icon(Icons.check, color: Colors.white, size: 34),
              ),
            ),
          ),
          const Positioned(
            left: 10,
            top: 28,
            child: _Dot(size: 5, color: Color(0xFFB6A9FA)),
          ),
          const Positioned(
            left: 35,
            top: 1,
            child: _Dot(size: 6, color: Color(0xFFB6A9FA)),
          ),
          const Positioned(
            right: 2,
            top: 26,
            child: _Dot(size: 5, color: Color(0xFFB6A9FA)),
          ),
        ],
      ),
    );
  }
}

class _PasswordIllustration extends StatelessWidget {
  const _PasswordIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 122,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 2,
            child: Container(
              width: 94,
              height: 94,
              decoration: const BoxDecoration(
                color: Color(0xFFF3F0FF),
                shape: BoxShape.circle,
              ),
            ),
          ),
          const Positioned(
            top: 24,
            child: Icon(Icons.lock, size: 56, color: Color(0xFF5B36F2)),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFECE8FF),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                '* * * *',
                style: TextStyle(
                  color: _purple,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _ShieldClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height * .18)
      ..lineTo(size.width * .9, size.height * .68)
      ..quadraticBezierTo(
        size.width * .72,
        size.height * .92,
        size.width / 2,
        size.height,
      )
      ..quadraticBezierTo(
        size.width * .28,
        size.height * .92,
        size.width * .1,
        size.height * .68,
      )
      ..lineTo(0, size.height * .18)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
