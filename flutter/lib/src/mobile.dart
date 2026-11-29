import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import 'forms.dart';
import 'glass.dart';
import 'metrics.dart';
import 'tokens.g.dart';

/// Écran mobile : grand titre en haut à gauche, actions à droite, puis le contenu.
/// Pas de barre latérale ni de barre d'outils (voir docs/regles-ux-ui-mobile.md).
///
/// Sous-écran (depuis la 0.8.0) : [onBack] ajoute une flèche retour seule, à gauche du titre (jamais le nom de
/// l'écran précédent).
///
/// [bottomBar] flotte en bas, au-dessus du contenu (panneau d'action, bouton principal) ; le
/// contenu défilant doit alors prévoir une marge basse pour ne pas rester caché dessous.
/// À placer sous un `AppBackground`.
class MobilePage extends StatelessWidget {
  const MobilePage({
    super.key,
    required this.title,
    this.actions = const [],
    required this.child,
    this.bottomBar,
    this.onBack,
  });

  final String title;
  final List<Widget> actions;

  /// Retour à l'écran précédent ; null sur un écran racine (onglet).
  final VoidCallback? onBack;
  final Widget child;
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    final metrics = DesignMetrics.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: metrics.screen),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: TokensMobile.sizePageToolbar),
                    child: Row(
                      children: [
                        if (onBack != null)
                          IconButton(
                            icon: Icon(Symbols.arrow_back, color: Theme.of(context).colorScheme.primary),
                            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                            onPressed: onBack,
                          )
                        else
                          const SizedBox(width: Tokens.spaceXs),
                        Expanded(child: PageTitle(title)),
                        ...actions,
                      ],
                    ),
                  ),
                  Expanded(child: child),
                ],
              ),
              if (bottomBar != null) Positioned(left: 0, right: 0, bottom: metrics.screen, child: bottomBar!),
            ],
          ),
        ),
      ),
    );
  }
}

/// Titre de page de la famille mobile (depuis la 0.9.0) : Kaushan Script (embarquée dans le paquet, une seule graisse :
/// jamais de gras), 32 sp, hauteur de ligne 1,1 pour que les hampes ne soient pas coupées, en dégradé léger de gauche à
/// droite (`color.pageTitle`, une paire par thème). Réservé aux titres de page : le texte courant et les titres de carte
/// restent en police du système. Le dégradé couvre la largeur du texte, pas celle de la ligne.
class PageTitle extends StatelessWidget {
  const PageTitle(this.text, {super.key});

  final String text;

  /// Famille déclarée dans le pubspec du paquet (fonts/KaushanScript-Regular.ttf, licence SIL OFL).
  static const family = 'KaushanScript';

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final from = dark ? TokensMobile.colorPageTitleDarkFrom : TokensMobile.colorPageTitleLightFrom;
    final to = dark ? TokensMobile.colorPageTitleDarkTo : TokensMobile.colorPageTitleLightTo;
    return Align(
      alignment: Alignment.centerLeft,
      child: Semantics(
        header: true,
        child: ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [from, to],
          ).createShader(bounds),
          // Marge : les traits de la script (queue du dernier « s », hampes) dépassent la boîte du texte ; hors du
          // dégradé ils resteraient blancs.
          child: Padding(
            padding: const EdgeInsets.fromLTRB(2, 6, 12, 6),
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: family,
                package: 'vb_design',
                fontSize: DesignMetrics.of(context).fontPageTitle,
                fontWeight: FontWeight.w400,
                height: 1.1,
                // La couleur est remplacée par le dégradé ; blanc pour que srcIn la prenne en entier.
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Estompe le haut d'une liste qui défile (depuis la 0.9.0) : à mesure que le contenu monte sous le titre de la page, ses
/// premiers [height] dp deviennent transparents au lieu d'être coupés net par une ligne. Au repos (liste tout en haut) rien
/// n'est estompé : la première carte reste entière. À poser **directement autour du défilant** (pas autour d'un champ de
/// recherche ni d'une barre flottante, qui s'estomperaient aussi) ; c'est le pendant du fondu du bas d'écran des applis.
/// Le premier défilant vertical sous lui commande l'effet.
class ScrollFade extends StatefulWidget {
  const ScrollFade({super.key, this.height = 28, required this.child});

  /// Hauteur de la zone qui s'estompe, en haut.
  final double height;
  final Widget child;

  @override
  State<ScrollFade> createState() => _ScrollFadeState();
}

class _ScrollFadeState extends State<ScrollFade> {
  /// 0 au repos, 1 dès que le contenu a défilé de [ScrollFade.height].
  double _strength = 0;

  bool _onScroll(ScrollNotification n) {
    if (n.depth != 0 || n.metrics.axis != Axis.vertical) return false;
    final s = (n.metrics.pixels / widget.height).clamp(0.0, 1.0);
    if (s != _strength) setState(() => _strength = s);
    return false;
  }

  @override
  Widget build(BuildContext context) => NotificationListener<ScrollNotification>(
    onNotification: _onScroll,
    child: ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) {
        final end = (widget.height / (rect.height <= 0 ? 1 : rect.height)).clamp(0.0, 1.0);
        final s = _strength;
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 1 - s),
            Colors.white.withValues(alpha: 1 - s * 0.55),
            Colors.white.withValues(alpha: 1 - s * 0.2),
            Colors.white,
            Colors.white,
          ],
          stops: [0, end * 0.35, end * 0.7, end, 1],
        ).createShader(rect);
      },
      child: widget.child,
    ),
  );
}

/// Ouvre une feuille basse en verre au-dessus d'un voile (réglages, choix).
/// Elle flotte à la marge d'écran, se ferme en la tirant vers le bas ou en touchant le voile.
Future<T?> showGlassSheet<T>(BuildContext context, {required String title, required WidgetBuilder builder}) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      barrierColor: Colors.black.withValues(alpha: Theme.of(context).brightness == Brightness.dark ? 0.45 : 0.18),
      builder: (context) => GlassSheet(title: title, child: builder(context)),
    );

/// Feuille basse : poignée, titre, contenu défilant. Voir [showGlassSheet].
class GlassSheet extends StatelessWidget {
  const GlassSheet({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final metrics = DesignMetrics.of(context);
    final media = MediaQuery.of(context);
    return Padding(
      // Au-dessus du clavier et de la zone de gestes du système.
      padding: EdgeInsets.fromLTRB(
        metrics.screen,
        metrics.screen,
        metrics.screen,
        metrics.screen + media.viewInsets.bottom + media.viewPadding.bottom,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: media.size.height * 0.8),
        child: Glass(
          strong: true,
          shadow: false,
          radius: metrics.radiusDialog,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: metrics.sheetHandle,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(metrics.card + 4, 12, metrics.card + 4, 4),
                child: Text(title, style: Theme.of(context).textTheme.titleMedium),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(metrics.card + 4, 8, metrics.card + 4, metrics.card + 4),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Titre d'une rubrique dans une feuille ou une carte (« Format », « Entrées à enregistrer »).
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.top = 0});

  final String text;

  /// Espace au-dessus (entre deux rubriques).
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: top, bottom: 8),
    child: Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    ),
  );
}

/// Puce à cocher : un choix parmi plusieurs qu'on peut cumuler (canaux), ou une option
/// (format, débit). Choisie : pleine, en accent. [sublabel] ajoute une seconde ligne (le nom
/// donné à un canal) ; [onLongPress] sert à une action secondaire (renommer).
class AppChip extends StatelessWidget {
  const AppChip({super.key, required this.label, this.sublabel, required this.selected, this.onTap, this.onLongPress});

  final String label;
  final String? sublabel;
  final bool selected;

  /// Null : puce désactivée (atténuée).
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final metrics = DesignMetrics.of(context);
    final dark = theme.brightness == Brightness.dark;
    final shape = BorderRadius.circular(metrics.radiusControl);
    final ink = selected ? scheme.onPrimary : scheme.onSurface;
    // Non choisie : même remplissage et même bordure qu'un champ de saisie.
    final fill = selected
        ? metrics.accentFill(theme.brightness)
        : (dark
              ? Tokens.colorGlassTintDark.withValues(alpha: 0.08)
              : Colors.white.withValues(alpha: metrics.isMobile ? 0.8 : 0.65));
    final border = selected
        ? metrics.accentFill(theme.brightness)
        : (dark
              ? Tokens.colorGlassHighlightDark.withValues(alpha: 0.16)
              : metrics.glassShadowLight.withValues(alpha: metrics.isMobile ? 0.14 : 0.08));
    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      child: Opacity(
        opacity: onTap == null ? 0.4 : 1,
        child: Material(
          color: fill,
          shape: RoundedRectangleBorder(
            borderRadius: shape,
            side: BorderSide(color: border),
          ),
          child: InkWell(
            onTap: onTap,
            onLongPress: onTap == null ? null : onLongPress,
            mouseCursor: onTap == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
            borderRadius: shape,
            child: Container(
              constraints: BoxConstraints(minHeight: metrics.control, minWidth: metrics.control),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    style: theme.textTheme.bodyMedium?.copyWith(color: ink, fontWeight: FontWeight.w600, height: 1.15),
                  ),
                  if (sublabel != null)
                    Text(
                      sublabel!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: ink.withValues(alpha: selected ? 0.9 : 0.7),
                        height: 1.15,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Aspect d'un [RoundButton].
enum RoundButtonStyle {
  /// Fond d'élément flottant, icône d'accent : action secondaire posée sur un contenu.
  overlay,

  /// Plein accent : l'action principale de l'écran.
  accent,

  /// Plein rouge, icône blanche : enregistrer, arrêter.
  danger,
}

/// Contour d'accent qui se trace autour d'un élément qui vient d'apparaître (une prise qu'on vient d'enregistrer, une piste ajoutée)
/// et s'efface ensuite : il attire l'œil une fois que la liste a défilé jusqu'à lui, sans rien laisser de permanent.
///
/// [play] passe à vrai (ou est vrai dès la création de l'élément) : le contour se joue une fois, [delay] puis [duration]. Le
/// contour apparaît en 15 % de [duration], reste, puis s'efface en fondu. Rien n'est joué si le système a coupé les animations.
/// [radius] : celui de l'élément entouré. Depuis la 0.9.2.
class FlashOutline extends StatefulWidget {
  const FlashOutline({
    super.key,
    required this.play,
    required this.child,
    this.radius = 12,
    this.borderRadius,
    this.outset = EdgeInsets.zero,
    this.joinTop = false,
    this.joinBottom = false,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 2600),
  });

  final bool play;
  final Widget child;
  final double radius;

  /// Coins différents selon le côté (depuis la 0.9.4) ; remplace [radius]. Pour une ligne en haut ou en bas d'une carte : les coins
  /// de la carte du côté du bord, ceux d'une ligne de l'autre.
  final BorderRadius? borderRadius;

  /// Dépassement du contour hors de l'élément (depuis la 0.9.4) : une ligne au bord d'une carte à marge interne y est entourée
  /// jusqu'au bord de la carte, sans espace. Le parent ne doit pas rogner ce dépassement.
  final EdgeInsets outset;

  /// Le contour continue au-dessus / en dessous (depuis la 0.9.4) : cet élément est une ligne d'un groupe d'éléments contigus qui n'ont
  /// qu'un contour, d'un seul tenant. Chaque ligne n'en trace que sa part (les côtés, plus le haut pour la première, le bas pour la
  /// dernière) ; toutes ont les mêmes [play], [delay] et [duration], donc le tracé est synchrone.
  final bool joinTop;
  final bool joinBottom;

  /// Attente avant le tracé (le temps que la liste ait fini de défiler jusqu'à l'élément).
  final Duration delay;
  final Duration duration;

  @override
  State<FlashOutline> createState() => _FlashOutlineState();
}

class _FlashOutlineState extends State<FlashOutline> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this);
  bool _started = false;

  Duration get _total => widget.delay + widget.duration;

  @override
  void initState() {
    super.initState();
    _c.duration = _total;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Not in initState: the media query is read
    if (widget.play && !_started) _start();
  }

  @override
  void didUpdateWidget(FlashOutline old) {
    super.didUpdateWidget(old);
    _c.duration = _total;
    if (widget.play && !old.play) {
      _start();
    } else if (!widget.play) {
      _started = false;
    }
  }

  void _start() {
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) return;
    _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// 0 → 1 in the first 15 %, held until 70 %, then back to 0.
  static double _alpha(double t) => t < 0.15 ? t / 0.15 : (t < 0.7 ? 1 : (1 - (t - 0.7) / 0.3).clamp(0, 1));

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    final o = widget.outset;
    // Always the same tree (no border at rest): the child keeps its state when the outline comes and goes
    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        widget.child,
        Positioned(
          left: -o.left,
          top: -o.top,
          right: -o.right,
          bottom: -o.bottom,
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) {
                final ms = _c.value * _total.inMilliseconds - widget.delay.inMilliseconds;
                final a = ms <= 0 || ms >= widget.duration.inMilliseconds
                    ? 0.0
                    : _alpha(ms / widget.duration.inMilliseconds);
                return CustomPaint(
                  painter: _FlashPainter(
                    alpha: a,
                    color: color,
                    radius: widget.borderRadius ?? BorderRadius.circular(widget.radius),
                    joinTop: widget.joinTop,
                    joinBottom: widget.joinBottom,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Trace le contour de [FlashOutline] (2 dp, à l'intérieur de la zone). Pour une ligne qui prolonge un groupe, le rectangle arrondi est
/// agrandi du côté joint puis rogné à la zone : seuls les côtés (et le haut / le bas non joints) restent visibles.
class _FlashPainter extends CustomPainter {
  _FlashPainter({
    required this.alpha,
    required this.color,
    required this.radius,
    required this.joinTop,
    required this.joinBottom,
  });

  final double alpha;
  final Color color;
  final BorderRadius radius;
  final bool joinTop;
  final bool joinBottom;

  @override
  void paint(Canvas canvas, Size size) {
    if (alpha == 0) return;
    const width = 2.0;
    // Past the corners' radius, so that the joined side shows no corner
    final reach = size.height + 64;
    final zone = Offset.zero & size;
    final rect = Rect.fromLTRB(
      zone.left + width / 2,
      zone.top + width / 2 - (joinTop ? reach : 0),
      zone.right - width / 2,
      zone.bottom - width / 2 + (joinBottom ? reach : 0),
    );
    canvas
      ..save()
      ..clipRect(zone)
      ..drawRRect(
        radius.toRRect(rect),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..color = color.withValues(alpha: alpha),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_FlashPainter old) =>
      old.alpha != alpha ||
      old.color != color ||
      old.radius != radius ||
      old.joinTop != joinTop ||
      old.joinBottom != joinBottom;
}

/// Bouton rond flottant (56 sur mobile) : une icône, toujours avec une bulle d'aide qui la nomme.
///
/// [loading] (depuis la 0.9.1) : une action est en cours de préparation (un morceau qui se charge, un envoi…) ; l'icône se fond en un
/// cercle de progression **dans le bouton**, qui reste en place (pas de disparition ni de réapparition), de la couleur de l'icône ;
/// les appuis sont ignorés et la bulle d'aide devient [loadingTooltip].
class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.style = RoundButtonStyle.overlay,
    this.filled = false,
    this.size,
    this.loading = false,
    this.loadingTooltip = 'Chargement',
  });

  final IconData icon;
  final String tooltip;

  /// Null : bouton désactivé (atténué).
  final VoidCallback? onPressed;
  final RoundButtonStyle style;

  /// Icône pleine (FILL 1) au lieu du contour : pastille « enregistrer », carré « arrêter ».
  final bool filled;

  /// Diamètre ; par défaut celui de la famille.
  final double? size;

  /// Une action est en préparation : l'icône devient un cercle de progression, les appuis sont ignorés.
  final bool loading;

  /// Bulle d'aide et libellé d'accessibilité pendant [loading].
  final String loadingTooltip;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final diameter = size ?? DesignMetrics.of(context).roundButton;
    final (fill, ink, border) = switch (style) {
      RoundButtonStyle.overlay => (
        dark ? TokensMobile.colorOverlayFillDark : TokensMobile.colorOverlayFillLight,
        scheme.primary,
        dark ? TokensMobile.colorOverlayBorderDark : TokensMobile.colorOverlayBorderLight,
      ),
      RoundButtonStyle.accent => (
        DesignMetrics.of(context).accentFill(Theme.of(context).brightness),
        scheme.onPrimary,
        Colors.transparent,
      ),
      RoundButtonStyle.danger => (scheme.error, scheme.onError, Colors.transparent),
    };
    final inactive = onPressed == null || loading;
    return Tooltip(
      message: loading ? loadingTooltip : tooltip,
      child: Opacity(
        // Atténué seulement quand il est désactivé : en chargement il garde sa couleur
        opacity: onPressed == null ? 0.4 : 1,
        child: Material(
          color: fill,
          shape: CircleBorder(side: BorderSide(color: border)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: loading ? null : onPressed,
            mouseCursor: inactive ? SystemMouseCursors.basic : SystemMouseCursors.click,
            customBorder: const CircleBorder(),
            child: SizedBox.square(
              dimension: diameter,
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 150),
                  child: loading
                      ? SizedBox.square(
                          key: const ValueKey('loading'),
                          dimension: diameter * 0.4,
                          child: CircularProgressIndicator(strokeWidth: 3, color: ink, semanticsLabel: loadingTooltip),
                        )
                      : Icon(
                          icon,
                          key: ValueKey(icon),
                          size: diameter * 0.46,
                          fill: filled ? 1 : 0,
                          color: ink,
                          semanticLabel: tooltip,
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Coche ronde d'une ligne en sélection multiple : vide, ou pleine en accent quand la ligne est choisie.
class SelectionMark extends StatelessWidget {
  const SelectionMark({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final metrics = DesignMetrics.of(context);
    final size = metrics.selectionMark;
    final fill = metrics.accentFill(Theme.of(context).brightness);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? fill : Colors.transparent,
        border: Border.all(color: selected ? fill : scheme.outline, width: 1.5),
      ),
      child: selected ? Icon(Symbols.check, size: size * 0.72, weight: 700, color: scheme.onPrimary) : null,
    );
  }
}

/// Une information d'une [InfoLine] : un texte, précédé d'un petit picto s'il y en a un.
class InfoItem {
  const InfoItem(this.text, {this.icon});

  final String text;
  final IconData? icon;
}

/// Ligne de détail sous un titre (durée, poids, réglages…) : des informations séparées, chacune avec son petit picto
/// (13 dp, atténué) pour structurer le texte. Passe à la ligne quand la place manque au lieu de tronquer.
class InfoLine extends StatelessWidget {
  const InfoLine({super.key, required this.items, this.color});

  final List<InfoItem> items;

  /// Couleur du texte ; par défaut le texte secondaire du thème.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = color ?? theme.colorScheme.onSurfaceVariant;
    final style = theme.textTheme.bodySmall?.copyWith(color: ink);
    return Wrap(
      spacing: 10,
      runSpacing: 1,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final item in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (item.icon != null) ...[
                Icon(item.icon, size: 13, color: ink.withValues(alpha: 0.75)),
                const SizedBox(width: 3),
              ],
              Flexible(child: Text(item.text, style: style)),
            ],
          ),
      ],
    );
  }
}

/// Carte dépliable : un en-tête (titre, sous-titre, actions, chevron) qu'on touche pour montrer
/// ou cacher ses lignes, séparées par un filet comme dans un [GlassGroup].
/// L'état ouvert / fermé appartient à l'appli ([expanded], [onToggle]).
class GlassDisclosure extends StatelessWidget {
  const GlassDisclosure({
    super.key,
    required this.title,
    this.subtitle,
    this.subtitleWidget,
    required this.expanded,
    required this.onToggle,
    this.onLongPress,
    this.trailing = const [],
    this.chevronLeading = false,
    this.insetChildren = false,
    required this.children,
  });

  final String title;
  final String? subtitle;

  /// Sous-titre composé (une [InfoLine]) à la place de [subtitle] (depuis la 0.9.5).
  final Widget? subtitleWidget;
  final bool expanded;
  final VoidCallback onToggle;

  /// Appui long sur l'en-tête (depuis la 0.9.3) : un raccourci vers une action (renommer), sans effet sur l'état ouvert / fermé. Pas de
  /// double appui : il retarderait l'appui simple qui déplie la carte, et le second appui la replierait.
  final VoidCallback? onLongPress;

  /// Actions à droite de l'en-tête, avant le chevron.
  final List<Widget> trailing;

  /// Chevron avant le titre au lieu de la fin : les actions de [trailing] s'alignent alors avec celles des lignes.
  final bool chevronLeading;

  /// Les lignes dépliées sont posées sur un fond creusé (plus sombre que l'en-tête) : l'en-tête se lit comme
  /// l'intitulé du bloc.
  final bool insetChildren;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final metrics = DesignMetrics.of(context);
    final inset = metrics.listPadding.left;
    final chevron = Padding(
      padding: EdgeInsets.only(left: chevronLeading ? 0 : 8, right: chevronLeading ? (inset + 4) / 2 : 8),
      child: AnimatedRotation(
        turns: expanded ? 0.25 : 0,
        duration: const Duration(milliseconds: 180),
        child: Icon(Symbols.chevron_right, size: metrics.icon, color: theme.colorScheme.onSurfaceVariant),
      ),
    );
    return Glass(
      radius: metrics.radiusGroup,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: expanded,
            child: InkWell(
              onTap: onToggle,
              onLongPress: onLongPress,
              mouseCursor: SystemMouseCursors.click,
              child: Container(
                constraints: BoxConstraints(minHeight: metrics.isMobile ? metrics.listRow + 8 : 44),
                padding: EdgeInsets.only(
                  // Chevron avant : centré entre le bord de la carte et le texte, qui garde sa place.
                  left: chevronLeading ? (inset + 4) / 2 : inset,
                  right: (inset - 8 < 4 ? 4 : inset - 8) + (chevronLeading ? 8 : 0),
                  top: 6,
                  bottom: 6,
                ),
                child: Row(
                  children: [
                    if (chevronLeading) chevron,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall),
                          if (subtitleWidget != null)
                            subtitleWidget!
                          else if (subtitle != null)
                            Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                            ),
                        ],
                      ),
                    ),
                    ...trailing,
                    if (!chevronLeading) chevron,
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: !expanded
                ? const SizedBox(width: double.infinity)
                : ColoredBox(
                    // Sombre : lignes dépliées en retrait sur un voile plus foncé ; clair : sur le blanc de la carte, séparées
                    // par les filets (un gris pâle se confondait avec le fond gris, DiRecLy #52).
                    color: insetChildren && theme.brightness == Brightness.dark
                        ? Colors.black.withValues(alpha: 0.24)
                        : Colors.transparent,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final child in children) ...[Divider(height: 1, indent: inset, endIndent: inset), child],
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Dialogue de saisie d'un nom (renommer) : un champ, Annuler / Enregistrer. Rend le texte saisi,
/// ou null si on annule. [allowEmpty] accepte un nom vide (pour l'effacer).
///
/// [fieldAction] (depuis la 0.9.9) : un bouton à droite, dans le champ (un micro de dictée, par exemple). Il reçoit le
/// contrôleur du champ (texte et sélection) et vit autant que le dialogue : son `dispose` est appelé quand le dialogue se
/// ferme, que ce soit par Enregistrer ou par Annuler, de quoi arrêter ce qu'il fait.
Future<String?> promptName(
  BuildContext context, {
  required String title,
  String initial = '',
  String label = 'Nom',
  bool allowEmpty = false,
  String saveLabel = 'Enregistrer',
  String cancelLabel = 'Annuler',
  Widget Function(BuildContext context, TextEditingController controller)? fieldAction,
}) {
  final controller = TextEditingController(text: initial)
    ..selection = TextSelection(baseOffset: 0, extentOffset: initial.length);
  final formKey = GlobalKey<FormState>();
  return showGlassDialog<String>(context, (context) {
    void submit() {
      if (formKey.currentState!.validate()) Navigator.pop(context, controller.text.trim());
    }

    return GlassDialog(
      title: title,
      width: 420,
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(cancelLabel)),
        FilledButton(onPressed: submit, child: Text(saveLabel)),
      ],
      child: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          validator: allowEmpty ? null : requiredField,
          onFieldSubmitted: (_) => submit(),
          decoration: InputDecoration(labelText: label, suffixIcon: fieldAction?.call(context, controller)),
        ),
      ),
    );
  });
}

/// Carte d'accueil teintée (bleu pâle / bleu nuit), à la manière de la carte d'état de Saracroche : une pastille
/// d'accent à gauche portant [icon], un [title] et un [subtitle] à sa droite, un [action] discret en haut à droite
/// (typiquement un bouton de réglages) et un [footer] facultatif sous le tout (bouton d'action principal).
class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.icon, required this.title, this.subtitle, this.action, this.footer});

  final IconData icon;
  final String title;
  final String? subtitle;

  /// En haut à droite, dans la marge de la carte ; en général un `IconButton` en accent.
  final Widget? action;
  final Widget? footer;

  /// Diamètre de la pastille d'icône.
  static const badge = 68.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final metrics = DesignMetrics.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: dark ? TokensMobile.colorHeroFillDark : TokensMobile.colorHeroFillLight,
        borderRadius: BorderRadius.circular(metrics.radiusSection + 4),
      ),
      padding: EdgeInsets.fromLTRB(metrics.card, metrics.card, action == null ? metrics.card : 4, metrics.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: badge,
                height: badge,
                decoration: BoxDecoration(
                  color: dark ? TokensMobile.colorHeroBadgeDark : TokensMobile.colorHeroBadgeLight,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 38, fill: 0, weight: 500, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    if (subtitle != null)
                      Text(subtitle!, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                  ],
                ),
              ),
              if (action != null) ...[const SizedBox(width: 4), action!],
            ],
          ),
          if (footer != null) ...[const SizedBox(height: 12), footer!],
        ],
      ),
    );
  }
}

/// Groupe de choix exclusifs (Auto / Clair / Sombre, formats, débits) : segments sur toute la largeur, le choisi
/// plein en accent. Préférer les [AppChip] quand les choix sont nombreux ou cumulables.
class AppToggleGroup<T> extends StatelessWidget {
  const AppToggleGroup({super.key, required this.options, required this.value, required this.onChanged});

  /// Valeur → libellé, dans l'ordre d'affichage.
  final Map<T, String> options;
  final T value;

  /// Null : groupe désactivé.
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) => SegmentedButton<T>(
    showSelectedIcon: false,
    segments: [for (final e in options.entries) ButtonSegment(value: e.key, label: Text(e.value, maxLines: 1))],
    selected: {value},
    onSelectionChanged: onChanged == null ? null : (s) => onChanged!(s.first),
  );
}

/// Onglet d'une [FloatingTabBar].
class TabBarItem {
  const TabBarItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// Barre d'onglets flottante (façon iOS, depuis la 0.8.0) : capsule posée en bas de l'écran, au-dessus du contenu qui
/// défile dessous. Une icône et un libellé court par onglet ; l'onglet choisi a une pastille, une icône pleine et la
/// couleur d'accent. Fond opaque à ~90 % (`color.overlay.*`), flou en plus là où il existe ; pas d'ombre.
///
/// À placer dans un `Stack` avec [FloatingTabBar.positioned] ; le contenu défilant garde une marge basse de
/// [FloatingTabBar.reserve] pour ne pas rester caché dessous.
class FloatingTabBar extends StatelessWidget {
  const FloatingTabBar({super.key, required this.items, required this.index, required this.onChanged});

  final List<TabBarItem> items;
  final int index;
  final ValueChanged<int> onChanged;

  /// Durée et courbe du glissement de la pastille ; l'appli peut faire glisser ses pages de la même façon.
  static const slideDuration = Duration(milliseconds: 320);
  static const slideCurve = Curves.easeOutCubic;

  /// Hauteur que la barre occupe en bas de l'écran (barre + marge), hors zone de gestes du système.
  static double reserve(BuildContext context) => TokensMobile.sizeTabBar + 2 * DesignMetrics.of(context).screen;

  /// La barre à sa place dans un `Stack` plein écran : marges latérales de 24, marge d'écran au-dessus de la zone de
  /// gestes du système.
  static Widget positioned(BuildContext context, {required Widget bar}) => Positioned(
    left: TokensMobile.spaceTabBarSide,
    right: TokensMobile.spaceTabBarSide,
    bottom: MediaQuery.paddingOf(context).bottom + DesignMetrics.of(context).screen,
    child: bar,
  );

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    const radius = BorderRadius.all(Radius.circular(TokensMobile.sizeTabBar / 2));
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: TokensMobile.sizeTabBar,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: dark ? TokensMobile.colorOverlayFillDark : TokensMobile.colorOverlayFillLight,
            borderRadius: radius,
            border: Border.all(
              color: dark ? TokensMobile.colorOverlayBorderDark : TokensMobile.colorOverlayBorderLight,
            ),
          ),
          // La pastille de l'onglet choisi glisse d'un onglet à l'autre (immédiate si les animations sont coupées).
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth / items.length;
              return Stack(
                children: [
                  AnimatedPositioned(
                    duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : slideDuration,
                    curve: slideCurve,
                    left: index * width,
                    top: 0,
                    bottom: 0,
                    width: width,
                    child: DecoratedBox(
                      decoration: ShapeDecoration(
                        shape: const StadiumBorder(),
                        // Pastille grise (voile de la couleur du texte) : l'onglet choisi se lit à son icône en accent.
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: dark ? 0.08 : 0.06),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      for (final (i, item) in items.indexed)
                        Expanded(
                          child: _Tab(item: item, selected: i == index, onTap: () => onChanged(i)),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.item, required this.selected, required this.onTap});

  final TabBarItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          mouseCursor: WidgetStateMouseCursor.clickable,
          // Couleur et remplissage de l'icône suivent la pastille en fondu.
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: selected ? 1 : 0),
            duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : FloatingTabBar.slideDuration,
            curve: FloatingTabBar.slideCurve,
            builder: (context, t, _) {
              final c = Color.lerp(scheme.onSurface, scheme.primary, t);
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.icon, size: 24, fill: t, color: c),
                  const SizedBox(height: 1),
                  Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.2,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: c,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
