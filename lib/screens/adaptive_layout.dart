import 'package:flutter/cupertino.dart';
import 'contact_groups.dart';
import 'contacts.dart';

const double largeScreenMinWidth = 600;

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int selectedListId = 0;

  void _onContactListSelected(int id) {
    setState(() {
      selectedListId = id;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {

        if (constraints.maxWidth > largeScreenMinWidth) {
          return _buildLargeScreenLayout();
        } else {
          return const ContactGroupsPage();
        }

      },
    );
  }

  Widget _buildLargeScreenLayout() {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Row(
          children: [

            // Sidebar
            SizedBox(
              width: 320,
              child: ContactGroupsPage(),
            ),

            // Divider
            Container(
              width: 1,
              color: CupertinoColors.separator,
            ),

            // Detail
            Expanded(
              child: ContactListsPage(listId: selectedListId),
            ),
          ],
        ),
      ),
    );
  }
}