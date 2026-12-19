import 'package:material_ui/material_ui.dart';

import '../data/dummy_data.dart';
import '../models/help_request.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'activity_page.dart';
import 'help_list_page.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'request_detail_page.dart';
import 'request_form_page.dart';

/// Kerangka utama aplikasi: AppBar logo, 4 halaman tab, dan BottomNavigationBar.
/// Semua data dan perubahan status disimpan di State ini memakai setState.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  int _nextId = 100;
  final List<HelpRequest> _requests = buildDummyRequests();

  void _switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  /// Menambahkan permintaan baru dari formulir ke urutan paling atas.
  void _addRequest(
    String title,
    HelpType type,
    String description,
    String location,
  ) {
    setState(() {
      _requests.insert(
        0,
        HelpRequest(
          id: _nextId++,
          title: title,
          type: type,
          description: description,
          location: location,
          requester: '$currentUserName (Anda)',
          timeLabel: 'Baru saja',
          isMine: true,
        ),
      );
    });
  }

  /// Pengguna menyatakan bersedia membantu permintaan orang lain.
  void _helpRequest(HelpRequest request) {
    setState(() {
      request.status = HelpStatus.inProgress;
      request.helpedByMe = true;
    });
  }

  /// Status bantuan diubah menjadi Selesai.
  void _finishRequest(HelpRequest request) {
    setState(() {
      request.status = HelpStatus.done;
    });
  }

  Future<void> _openForm() async {
    final goToActivity = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => RequestFormPage(onSubmit: _addRequest)),
    );
    if (!mounted) return;
    if (goToActivity == true) _switchTab(2);
  }

  void _openDetail(HelpRequest request) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RequestDetailPage(
          request: request,
          onHelp: () => _helpRequest(request),
          onFinish: () => _finishRequest(request),
          onOpenActivity: () => _switchTab(2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        requests: _requests,
        onOpenDetail: _openDetail,
        onOpenForm: _openForm,
        onSeeAll: () => _switchTab(1),
      ),
      HelpListPage(requests: _requests, onOpenDetail: _openDetail),
      ActivityPage(
        requests: _requests,
        onOpenDetail: _openDetail,
        onFinish: _finishRequest,
      ),
      ProfilePage(requests: _requests),
    ];

    return Scaffold(
      appBar: const SipakabajiAppBar(),
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _switchTab,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.sage,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        selectedFontSize: 12.5,
        unselectedFontSize: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.volunteer_activism_outlined),
            activeIcon: Icon(Icons.volunteer_activism_rounded),
            label: 'Bantuan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment_rounded),
            label: 'Aktivitas',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
