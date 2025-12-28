import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/post_bloc.dart';
import '../bloc/post_event.dart';
import '../data/post_model.dart';

class PostFormPage extends StatefulWidget {
  final PostModel? post;

  const PostFormPage({super.key, this.post});

  @override
  State<PostFormPage> createState() => _PostFormPageState();
}

class _PostFormPageState extends State<PostFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.post?.title);
    _contentController =
        TextEditingController(text: widget.post?.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.post == null ? 'Tambah Post' : 'Edit Post'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration:
                    const InputDecoration(labelText: 'Judul'),
                validator: (v) =>
                    v!.isEmpty ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                decoration:
                    const InputDecoration(labelText: 'Konten'),
                validator: (v) =>
                    v!.isEmpty ? 'Konten wajib diisi' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final post = PostModel(
                      id: widget.post?.id ?? 0,
                      title: _titleController.text,
                      content: _contentController.text,
                    );

                    if (widget.post == null) {
                      context.read<PostBloc>().add(AddPost(post));
                    } else {
                      context
                          .read<PostBloc>()
                          .add(UpdatePost(widget.post!.id, post));
                    }

                    Navigator.pop(context);
                  }
                },
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
