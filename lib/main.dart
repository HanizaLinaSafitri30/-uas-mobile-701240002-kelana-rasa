
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'database_helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KelanaRasaApp());
}

const purple = Color(0xFF665477);
const lilac = Color(0xFFE9E0F5);
const yellow = Color(0xFFFFF1C9);
const pink = Color(0xFFF9DDE8);
const blue = Color(0xFFDDECFB);

class CollectionItem {
  final int? id;
  final String collectionKey;
  final String title;
  final String note;
  final Uint8List? imageBytes;

  const CollectionItem({
    this.id,
    required this.collectionKey,
    required this.title,
    required this.note,
    this.imageBytes,
  });

  Map<String, dynamic> toMap() {
    return {
      'collection_key': collectionKey,
      'title': title,
      'note': note,
      'image_bytes': imageBytes,
    };
  }

  factory CollectionItem.fromMap(Map<String, dynamic> map) {
    final image = map['image_bytes'];

    return CollectionItem(
      id: map['id'] as int,
      collectionKey: map['collection_key'] as String,
      title: map['title'] as String,
      note: map['note'] as String,
      imageBytes: image == null
          ? null
          : Uint8List.fromList(image as List<int>),
    );
  }
}

class KelanaRasaApp extends StatelessWidget {
  const KelanaRasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kelana Rasa',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: yellow,
        fontFamily: 'Georgia',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void openCollection(
    BuildContext context, {
    required String key,
    required String title,
    required String subtitle,
    required Color color,
    required Color iconColor,
    required IconData icon,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CollectionPage(
          collectionKey: key,
          title: title,
          subtitle: subtitle,
          color: color,
          iconColor: iconColor,
          icon: icon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),
              const Text(
                'Kelana Rasa',
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: purple,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '✿  a little scrapbook of my favorites  ✿',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFFAA8E9E),
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  color: lilac,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: purple.withValues(alpha: 0.12),
                      blurRadius: 10,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('🌼', style: TextStyle(fontSize: 27)),
                    SizedBox(height: 17),
                    Text(
                      'Selamat datang\ndi ruang pribadimu.',
                      style: TextStyle(
                        fontSize: 24,
                        height: 1.35,
                        fontWeight: FontWeight.bold,
                        color: purple,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Di sini, segala hal yang pernah menarik '
                      'hatimu boleh menetap. Tambahkan cerita, '
                      'abadikan kenangan, dan penuhi ruang ini '
                      'dengan hal-hal yang kamu sukai.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.7,
                        color: Color(0xFF796B87),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Selamat menambahkan kenangan terbaru.',
                      style: TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF796B87),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Ruang Koleksimu ✿',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: purple,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pilih folder untuk menjelajahi koleksimu.',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9A8DA3),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: FolderCard(
                      title: 'Taman\nKecil',
                      subtitle: 'my flowers',
                      icon: Icons.local_florist,
                      color: pink,
                      iconColor: const Color(0xFFB87594),
                      sticker: '🌷',
                      onTap: () => openCollection(
                        context,
                        key: 'flowers',
                        title: 'Taman Kecil',
                        subtitle: 'Kumpulan bunga kesukaanmu',
                        color: pink,
                        iconColor: const Color(0xFFB87594),
                        icon: Icons.local_florist,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FolderCard(
                      title: 'Bingkai\nKisah',
                      subtitle: 'my movies',
                      icon: Icons.movie_outlined,
                      color: blue,
                      iconColor: const Color(0xFF6E91B8),
                      sticker: '🎀',
                      onTap: () => openCollection(
                        context,
                        key: 'movies',
                        title: 'Bingkai Kisah',
                        subtitle: 'Film-film yang pernah kamu tonton',
                        color: blue,
                        iconColor: const Color(0xFF6E91B8),
                        icon: Icons.movie_outlined,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FolderCard(
                      title: 'Lembar\nAksara',
                      subtitle: 'my books',
                      icon: Icons.menu_book_outlined,
                      color: lilac,
                      iconColor: const Color(0xFF8873A6),
                      sticker: '📖',
                      onTap: () => openCollection(
                        context,
                        key: 'books',
                        title: 'Lembar Aksara',
                        subtitle: 'Novel dan buku bacaanmu',
                        color: lilac,
                        iconColor: const Color(0xFF8873A6),
                        icon: Icons.menu_book_outlined,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Center(
                child: Text(
                  '✿  ♡  ✧  ♡  ✿\n'
                  'Sebab hal-hal kecil pun layak dikenang.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 2,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFFAA9BB0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FolderCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String sticker;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const FolderCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.sticker,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.85,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            top: 9,
            right: 2,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
                boxShadow: [
                  BoxShadow(
                    color: iconColor.withValues(alpha: 0.16),
                    blurRadius: 8,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            top: 7,
            right: 4,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(17),
                onTap: onTap,
                child: Ink(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(
                      color: Colors.white,
                      width: 2.5,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 8,
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 32, color: iconColor),
                            const SizedBox(height: 10),
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                height: 1.3,
                                color: iconColor,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              subtitle,
                              style: TextStyle(
                                fontSize: 9,
                                fontStyle: FontStyle.italic,
                                color: iconColor.withValues(alpha: 0.8),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Icon(
                              Icons.favorite,
                              size: 12,
                              color: iconColor.withValues(alpha: 0.6),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 10,
            child: IgnorePointer(
              child: Container(
                width: 35,
                height: 13,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(7),
                  ),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ),
          Positioned(
            top: -7,
            right: -2,
            child: IgnorePointer(
              child: Text(
                sticker,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CollectionPage extends StatefulWidget {
  final String collectionKey;
  final String title;
  final String subtitle;
  final Color color;
  final Color iconColor;
  final IconData icon;

  const CollectionPage({
    super.key,
    required this.collectionKey,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.iconColor,
    required this.icon,
  });

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  final ImagePicker picker = ImagePicker();

  List<CollectionItem> items = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  Future<void> loadItems() async {
    try {
      final data = await DatabaseHelper.instance.getItems(
        widget.collectionKey,
      );

      if (!mounted) return;

      setState(() {
        items = data.map(CollectionItem.fromMap).toList();
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'Gagal memuat koleksi: $e';
      });
    }
  }

  Future<void> showItemForm({CollectionItem? item}) async {
    final titleController = TextEditingController(
      text: item?.title ?? '',
    );
    final noteController = TextEditingController(
      text: item?.note ?? '',
    );

    Uint8List? selectedImage = item?.imageBytes;
    String? titleError;

    try {
      final result = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                backgroundColor: const Color(0xFFFFFCF5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                title: Text(
                  item == null
                      ? 'Tambahkan kenangan ✿'
                      : 'Edit kenangan ✿',
                  style: TextStyle(
                    color: widget.iconColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: titleController,
                        onChanged: (value) {
                          if (value.trim().isNotEmpty) {
                            setDialogState(() {
                              titleError = null;
                            });
                          }
                        },
                        decoration: InputDecoration(
                          labelText: 'Nama / Judul',
                          errorText: titleError,
                          filled: true,
                          fillColor: widget.color.withValues(alpha: 0.5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 13),
                      TextField(
                        controller: noteController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Catatan',
                          filled: true,
                          fillColor: widget.color.withValues(alpha: 0.5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      if (selectedImage != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.memory(
                            selectedImage!,
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        Container(
                          height: 100,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: widget.color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.add_photo_alternate_outlined,
                            size: 35,
                            color: widget.iconColor,
                          ),
                        ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final photo = await picker.pickImage(
                            source: ImageSource.gallery,
                            imageQuality: 75,
                            maxWidth: 1200,
                          );

                          if (photo != null) {
                            final bytes = await photo.readAsBytes();

                            setDialogState(() {
                              selectedImage = bytes;
                            });
                          }
                        },
                        icon: const Icon(Icons.photo_library_outlined),
                        label: const Text('Pilih foto'),
                      ),
                      if (selectedImage != null)
                        TextButton(
                          onPressed: () {
                            setDialogState(() {
                              selectedImage = null;
                            });
                          },
                          child: const Text(
                            'Hapus foto',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext, false);
                    },
                    child: const Text('Batal'),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: widget.iconColor,
                    ),
                    onPressed: () {
                      if (titleController.text.trim().isEmpty) {
                        setDialogState(() {
                          titleError = 'Nama / Judul wajib diisi.';
                        });
                        return;
                      }

                      Navigator.pop(dialogContext, true);
                    },
                    child: const Text('Simpan'),
                  ),
                ],
              );
            },
          );
        },
      );

      if (result == true && mounted) {
        final newItem = CollectionItem(
          id: item?.id,
          collectionKey: widget.collectionKey,
          title: titleController.text.trim(),
          note: noteController.text.trim(),
          imageBytes: selectedImage,
        );

        if (item == null) {
          await DatabaseHelper.instance.insertItem(newItem.toMap());
        } else {
          await DatabaseHelper.instance.updateItem(
            item.id!,
            newItem.toMap(),
          );
        }

        await loadItems();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan koleksi: $e'),
          ),
        );
      }
    } finally {
      titleController.dispose();
      noteController.dispose();
    }
  }

  Future<void> deleteItem(int index) async {
    final item = items[index];

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFFFFFCF5),
        title: const Text('Hapus koleksi?'),
        content: const Text(
          'Kamu yakin ingin menghapus koleksi ini?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      try {
        await DatabaseHelper.instance.deleteItem(item.id!);
        await loadItems();
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menghapus koleksi: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: yellow,
        foregroundColor: purple,
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showItemForm(),
        backgroundColor: widget.iconColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    widget.icon,
                    color: widget.iconColor,
                    size: 30,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.subtitle,
                    style: TextStyle(color: widget.iconColor),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Text(
              'Daftar Koleksi (${items.length})',
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: purple,
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : errorMessage != null
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                errorMessage!,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),
                              FilledButton(
                                onPressed: loadItems,
                                child: const Text('Coba lagi'),
                              ),
                            ],
                          ),
                        )
                      : items.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.auto_stories_outlined,
                                    size: 55,
                                    color: widget.iconColor,
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'Belum ada koleksi di sini.',
                                    style: TextStyle(
                                      color: Color(0xFF796B87),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  const Text(
                                    'Mulai simpan hal-hal kesukaanmu.',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFFAA9BB0),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  FilledButton.icon(
                                    onPressed: () => showItemForm(),
                                    icon: const Icon(Icons.add),
                                    label: const Text(
                                      'Tambah koleksi pertama',
                                    ),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: widget.iconColor,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 18,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              itemCount: items.length,
                              itemBuilder: (context, index) {
                                final item = items[index];

                                return InkWell(
                                  borderRadius: BorderRadius.circular(17),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            CollectionDetailPage(
                                          item: item,
                                          color: widget.color,
                                          iconColor: widget.iconColor,
                                          icon: widget.icon,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 13),
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFFCF5),
                                      borderRadius: BorderRadius.circular(17),
                                      border: Border.all(
                                        color: widget.color,
                                        width: 2,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: purple.withValues(alpha: 0.06),
                                          blurRadius: 5,
                                          offset: const Offset(1, 3),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: item.imageBytes != null
                                              ? Image.memory(
                                                  item.imageBytes!,
                                                  width: 90,
                                                  height: 90,
                                                  fit: BoxFit.cover,
                                                )
                                              : Container(
                                                  width: 90,
                                                  height: 90,
                                                  color: widget.color,
                                                  child: Icon(
                                                    widget.icon,
                                                    size: 35,
                                                    color: widget.iconColor,
                                                  ),
                                                ),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Text(
                                            item.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                              color: purple,
                                            ),
                                          ),
                                        ),
                                        PopupMenuButton<String>(
                                          onSelected: (value) {
                                            if (value == 'edit') {
                                              showItemForm(item: item);
                                            } else {
                                              deleteItem(index);
                                            }
                                          },
                                          itemBuilder: (context) => const [
                                            PopupMenuItem(
                                              value: 'edit',
                                              child: Row(
                                                children: [
                                                  Icon(Icons.edit_outlined),
                                                  SizedBox(width: 8),
                                                  Text('Edit'),
                                                ],
                                              ),
                                            ),
                                            PopupMenuItem(
                                              value: 'delete',
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.delete_outline,
                                                    color: Colors.red,
                                                  ),
                                                  SizedBox(width: 8),
                                                  Text('Hapus'),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }
}

class CollectionDetailPage extends StatelessWidget {
  final CollectionItem item;
  final Color color;
  final Color iconColor;
  final IconData icon;

  const CollectionDetailPage({
    super.key,
    required this.item,
    required this.color,
    required this.iconColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: yellow,
      appBar: AppBar(
        backgroundColor: yellow,
        foregroundColor: purple,
        title: const Text(
          'Detail Kenangan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFCF5),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: color, width: 3),
              ),
              child: item.imageBytes != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.memory(
                        item.imageBytes!,
                        width: double.infinity,
                        height: 280,
                        fit: BoxFit.cover,
                      ),
                    )
                  : Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        icon,
                        size: 65,
                        color: iconColor,
                      ),
                    ),
            ),
            const SizedBox(height: 25),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: purple,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: lilac,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Catatan kecil ✿',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: purple,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.note.isEmpty
                        ? 'Belum ada catatan untuk kenangan ini.'
                        : item.note,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.8,
                      color: Color(0xFF796B87),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
