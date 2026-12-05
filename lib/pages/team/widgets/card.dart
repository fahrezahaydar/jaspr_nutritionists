part of "../team.dart";

class TeamCard extends StatelessComponent {
  const TeamCard(this.data, {super.key});
  final TeamMember data;
  @override
  Component build(BuildContext context) {
    return div(classes: "flex flex-col -space-y-52 self-stretch flex-1 grow ", [
      img(
        alt: data.name,
        width: 800,
        height: 1200,
        loading: MediaLoading.lazy,
        attributes: {
          'srcset':
              '${data.image.replaceAll('.webp', '-400.webp')} 400w, ${data.image} 800w',
          'sizes': '(min-width: 1280px) 22vw, (min-width: 768px) 45vw, 90vw',
          'decoding': 'async',
        },
        classes:
            "self-stretch object-cover object-bottom rounded-[10px] d:rounded-xl bg-green-70 aspect-2/3 bg-[url(/images/grid.webp)] object-cover]",
        src: data.image,
      ),
      div(
        classes:
            "flex flex-col gap-2 p-20 l:p-30 max-w-[80%] rounded-tr-[20px] bg-green-95",
        [
          h2(
            classes:
                "text-start text-[18px] l:text-[20px] d:text-[24px] font-semibold leading-[150%] text-gray-15",
            [text(data.name)],
          ),
          p(classes: "text-start", [text(data.job)]),
        ],
      ),
    ]);
  }
}
