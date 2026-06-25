import 'package:flutter/material.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import '../providers/blog_provider.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    await context.read<BlogProvider>().addPost(
          title: _titleController.text,
          content: _contentController.text,
        );

    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Neuer Beitrag')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.all(context.spacing.lg),
            children: [
              Text(
                'Schreibe einen Beitrag',
                style: context.text.headline.copyWith(
                  color: context.colors.text,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: context.spacing.sm),
              Text(
                'Titel und Inhalt werden nur lokal auf deinem Gerät gespeichert.',
                style: context.text.body.copyWith(color: context.colors.textMuted),
              ),
              SizedBox(height: context.spacing.xl),
              TextFormField(
                controller: _titleController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Titel',
                  hintText: 'z. B. Mein erster Flutter Blog',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Bitte gib einen Titel ein.';
                  }
                  return null;
                },
              ),
              SizedBox(height: context.spacing.lg),
              TextFormField(
                controller: _contentController,
                minLines: 10,
                maxLines: 18,
                decoration: const InputDecoration(
                  alignLabelWithHint: true,
                  labelText: 'Inhalt',
                  hintText: 'Schreibe deinen Beitrag...',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Bitte gib einen Inhalt ein.';
                  }
                  return null;
                },
              ),
              SizedBox(height: context.spacing.xl),
              TwButton.primary(
                label: _isSaving ? 'Speichert...' : 'Beitrag speichern',
                icon: Icons.save_rounded,
                onPressed: _isSaving ? null : _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
