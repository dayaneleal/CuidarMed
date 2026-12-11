import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CuidarMed')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Hoje',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'A agenda diária será adicionada na próxima etapa.',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.push('/pessoa-assistida'),
              child: const Text('Cadastrar pessoa assistida'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.push('/medicamentos'),
              child: const Text('Ver medicamentos'),
            ),
          ],
        ),
      ),
    );
  }
}
