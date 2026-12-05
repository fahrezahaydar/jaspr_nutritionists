import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:nutritionist/widgets/cta.dart';

import '../../data/model/header.dart';
import '../../data/model/team_member.dart';
import '../../data/model/team_section.dart';
import '../../data/raw/team_raw.dart';
import '../../utils/stylesheet.dart';
import '../../widgets/page_header.dart';
import '../../widgets/tab_menu.dart';

part 'widgets/card.dart';

class Team extends StatefulComponent {
  const Team();

  static Header get header => Header.fromMap(teamHeader);
  static Header get teamCTA => Header.fromMap(cta);
  static List<TeamSection> get team {
    return teamData.entries.map((entry) {
      return TeamSection.fromMap(entry.key, entry.value);
    }).toList();
  }

  static List<String> get teamList => TeamSection.titleList(team);

  @override
  State<Team> createState() => TeamState();
}

class TeamState extends State<Team> {
  int selectedSection = 0;

  @override
  Component build(BuildContext context) {
    final sections = Team.team;

    return div(classes: "page py-50 l:py-80 d:py-100", [
      div(classes: "flex flex-col self-stretch", [
        PageHeader(Team.header),
        section([
          TabMenu(
            data: Team.teamList,
            selectedIndex: selectedSection,
            onSelect: (index) => setState(() => selectedSection = index),
          ),
        ]),
      ]),
      section(
        classes: "self-stretch ${Stylesheet.gap30}",
        attributes: {'role': 'tabpanel'},
        [TeamDetails(sections[selectedSection])],
      ),
      CTA(Team.teamCTA, buttonText: "Apply Now"),
    ]);
  }
}

class TeamDetails extends StatelessComponent {
  const TeamDetails(this.section);
  final TeamSection section;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          "grid grid-cols-1 t:grid-cols-2 l:grid-cols-3 d:grid-cols-4 ${Stylesheet.gap20} self-stretch",
      [
        for (var i = 0; i < section.members.length; i++)
          TeamCard(section.members[i]),
      ],
    );
  }
}
