import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen
    extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  final _xpService = XpService();
  final _usernameCtrl =
      TextEditingController();
  final _picker = ImagePicker();

  int? _selectedIconIndex;
  String? _pickedImagePath;

  final _defaultIcons = const [
    {
      'icon': Icons.person,
      'color': Colors.blue,
    },
    {
      'icon': Icons.fitness_center,
      'color': Colors.redAccent,
    },
    {
      'icon': Icons.sports_martial_arts,
      'color': Colors.green,
    },
    {
      'icon': Icons.directions_run,
      'color': Colors.orange,
    },
    {
      'icon': Icons.self_improvement,
      'color': Colors.purple,
    },
    {
      'icon': Icons.sports_gymnastics,
      'color': Colors.teal,
    },
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _xpService.init();
    _usernameCtrl.text =
        _xpService.username;
    setState(() {
      _selectedIconIndex =
          _xpService.avatarIconIndex ??
          0;
      _pickedImagePath =
          _xpService.avatarPath;
    });
  }

  Future<void> _pickImage(
    ImageSource source,
  ) async {
    final picked = await _picker
        .pickImage(
          source: source,
          preferredCameraDevice:
              CameraDevice.front,
          imageQuality: 85,
        );
    if (picked == null) return;

    if (!mounted) return;

    final useIt = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor:
            AppTheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(
            24,
          ),
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              const Text(
                'Preview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CircleAvatar(
                radius: 80,
                backgroundColor:
                    AppTheme
                        .surfaceLight,
                backgroundImage:
                    FileImage(
                      File(picked.path),
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                'This will be cropped to fit',
                style: TextStyle(
                  color: AppTheme
                      .textMuted,
                  fontSize: 13,
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.pop(
                            context,
                            false,
                          ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor:
                            Colors
                                .white,
                        side: const BorderSide(
                          color: AppTheme
                              .textMuted,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                        ),
                      ),
                      child: const Text(
                        'Retake',
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () =>
                          Navigator.pop(
                            context,
                            true,
                          ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            AppTheme
                                .accent,
                        foregroundColor:
                            Colors
                                .white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                        ),
                      ),
                      child: const Text(
                        'Use This',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (useIt == true) {
      setState(() {
        _pickedImagePath = picked.path;
        _selectedIconIndex = null;
      });
    }
  }

  Future<void> _save() async {
    await _xpService.saveProfile(
      username:
          _usernameCtrl.text
              .trim()
              .isEmpty
          ? 'Raj'
          : _usernameCtrl.text.trim(),
      avatarPath: _pickedImagePath,
      avatarIconIndex:
          _selectedIconIndex,
    );
    if (mounted) Navigator.pop(context);
  }

  Widget _buildAvatar(double radius) {
    if (_pickedImagePath != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor:
            AppTheme.surfaceLight,
        backgroundImage: FileImage(
          File(_pickedImagePath!),
        ),
        onBackgroundImageError:
            (_, __) {},
      );
    }
    final idx = _selectedIconIndex ?? 0;
    final icon =
        _defaultIcons[idx]['icon']
            as IconData;
    final color =
        _defaultIcons[idx]['color']
            as Color;
    return CircleAvatar(
      radius: radius,
      backgroundColor: color
          .withOpacity(0.2),
      child: Icon(
        icon,
        color: color,
        size: radius * 0.6,
      ),
    );
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor:
            Colors.transparent,
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(
          AppTheme.padding,
        ),
        children: [
          Center(
            child: Stack(
              children: [
                _buildAvatar(50),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () =>
                        _pickImage(
                          ImageSource
                              .camera,
                        ),
                    child: Container(
                      padding:
                          const EdgeInsets.all(
                            6,
                          ),
                      decoration: BoxDecoration(
                        color: AppTheme
                            .accent,
                        shape: BoxShape
                            .circle,
                        border: Border.all(
                          color:
                              AppTheme
                                  .bg,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons
                            .camera_alt,
                        size: 16,
                        color: Colors
                            .white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          TextField(
            controller: _usernameCtrl,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
            decoration: InputDecoration(
              labelText: 'Username',
              labelStyle:
                  const TextStyle(
                    color: AppTheme
                        .textMuted,
                  ),
              filled: true,
              fillColor:
                  AppTheme.surface,
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(
                      12,
                    ),
                borderSide:
                    BorderSide.none,
              ),
              contentPadding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
            ),
          ),
          const SizedBox(height: 32),

          const Text(
            'Choose Avatar',
            style: TextStyle(
              fontSize: 13,
              fontWeight:
                  FontWeight.w600,
              color: AppTheme.textMuted,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics:
                const NeverScrollableScrollPhysics(),
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
            itemCount:
                _defaultIcons.length,
            itemBuilder: (context, index) {
              final item =
                  _defaultIcons[index];
              final selected =
                  _selectedIconIndex ==
                      index &&
                  _pickedImagePath ==
                      null;
              return GestureDetector(
                onTap: () => setState(
                  () {
                    _selectedIconIndex =
                        index;
                    _pickedImagePath =
                        null;
                  },
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: selected
                        ? (item['color']
                                  as Color)
                              .withOpacity(
                                0.2,
                              )
                        : AppTheme
                              .surface,
                    borderRadius:
                        BorderRadius.circular(
                          16,
                        ),
                    border: selected
                        ? Border.all(
                            color:
                                item['color']
                                    as Color,
                            width: 2,
                          )
                        : null,
                  ),
                  child: Icon(
                    item['icon']
                        as IconData,
                    color:
                        item['color']
                            as Color,
                    size: 32,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () =>
                      _pickImage(
                        ImageSource
                            .gallery,
                      ),
                  icon: const Icon(
                    Icons.photo_library,
                    size: 18,
                  ),
                  label: const Text(
                    'Gallery',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppTheme
                            .surface,
                    foregroundColor:
                        Colors.white,
                    elevation: 0,
                    padding:
                        const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () =>
                      _pickImage(
                        ImageSource
                            .camera,
                      ),
                  icon: const Icon(
                    Icons.camera_alt,
                    size: 18,
                  ),
                  label: const Text(
                    'Selfie',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppTheme
                            .surface,
                    foregroundColor:
                        Colors.white,
                    elevation: 0,
                    padding:
                        const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                            12,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    AppTheme.accent,
                foregroundColor:
                    Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                        12,
                      ),
                ),
              ),
              child: const Text(
                'Save Changes',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
