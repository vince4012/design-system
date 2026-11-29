// GÉNÉRÉ par tool/generate_tokens.dart depuis tokens/tokens.json et tokens/tokens.mobile.json
// — ne pas modifier à la main.
// ignore_for_file: public_member_api_docs

import 'dart:ui';

/// Valeurs de design communes, famille desktop (voir tokens/tokens.json et docs/regles-ux-ui.md).
abstract final class Tokens {
  /// Bleu vif, thème clair (boutons, liens, sélection) : le bleu de Saracroche #0088FF assombri pour tenir 4,5:1 sur le fond sable (5,4:1 avec du texte blanc).
  static const colorAccentLight = Color(0xFF006AC7);
  /// Bleu électrique, thème sombre (bleu vif de Saracroche). 5,2:1 sur le fond ardoise.
  static const colorAccentDark = Color(0xFF0091FF);
  /// Texte et icônes sur l'accent, thème clair (5,5:1).
  static const colorOnAccentLight = Color(0xFFFFFFFF);
  /// Texte et icônes sur l'accent, thème sombre (5,5:1).
  static const colorOnAccentDark = Color(0xFF08162E);
  /// Fond d'appli, haut du dégradé (clair) : sable clair. Le fond porte le dégradé, les cartes sont unies.
  static const colorBackgroundLightTop = Color(0xFFFAF8F4);
  /// Fond d'appli, bas du dégradé (clair).
  static const colorBackgroundLightBottom = Color(0xFFEAE6DF);
  /// Fond d'appli, haut du dégradé (sombre) : ardoise bleutée. Le fond porte le dégradé, les cartes sont unies.
  static const colorBackgroundDarkTop = Color(0xFF1D232D);
  /// Fond d'appli, bas du dégradé (sombre).
  static const colorBackgroundDarkBottom = Color(0xFF090B0E);
  /// Surfaces opaques (menus, sélecteurs), clair.
  static const colorSurfaceLight = Color(0xFFF7F5F1);
  /// Surfaces opaques (menus, sélecteurs), sombre.
  static const colorSurfaceDark = Color(0xFF262B35);
  /// Texte courant et titres, clair : schiste.
  static const colorInkLight = Color(0xFF23262B);
  /// Texte courant et titres, sombre : sable clair.
  static const colorInkDark = Color(0xFFE8E6E1);
  /// Texte secondaire, clair (5,2:1 sur le fond).
  static const colorInkMutedLight = Color(0xFF5E6269);
  /// Texte secondaire, sombre (7,1:1 sur le fond).
  static const colorInkMutedDark = Color(0xFFA9ABB0);
  /// Succès, teinte vive (pastilles, icônes, fonds teintés), clair : vert franc de Saracroche.
  static const colorStatusSuccessFillLight = Color(0xFF36C759);
  /// Succès, teinte vive, sombre : vert franc de Saracroche.
  static const colorStatusSuccessFillDark = Color(0xFF2ED158);
  /// Succès, texte (étiquettes) sur fond teinté, clair (4,9:1).
  static const colorStatusSuccessInkLight = Color(0xFF0D6E2C);
  /// Succès, texte, sombre (6,3:1 sur fond teinté).
  static const colorStatusSuccessInkDark = Color(0xFF2ED158);
  /// Attention, teinte vive, clair : jaune vif de l'interrupteur Saracroche (même or que la signature).
  static const colorStatusWarningFillLight = Color(0xFFFEC600);
  /// Attention, teinte vive, sombre.
  static const colorStatusWarningFillDark = Color(0xFFFEC600);
  /// Attention, texte clair : posé sur l'étiquette jaune pleine (7,3:1). Brun foncé, plus lisible que le brun clair sur fond teinté.
  static const colorStatusWarningInkLight = Color(0xFF4A3600);
  /// Attention, texte, sombre (7,7:1 sur fond teinté).
  static const colorStatusWarningInkDark = Color(0xFFFEC600);
  /// Attention, fond teinté d'un message, clair : jaune pâle. Texte 13,6:1, encre d'attention 10,4:1.
  static const colorStatusWarningTintLight = Color(0xFFFFF3C2);
  /// Attention, fond teinté d'un message, sombre : brun-jaune très sombre. Texte 12,7:1, encre 10:1.
  static const colorStatusWarningTintDark = Color(0xFF2A2200);
  /// Erreur, teinte vive (boutons destructifs, bordures, icônes), clair : le rouge de Saracroche #FF383C assombri pour tenir 4,5:1 avec du texte blanc.
  static const colorStatusDangerFillLight = Color(0xFFE5262B);
  /// Erreur, teinte vive, sombre : rouge de Saracroche.
  static const colorStatusDangerFillDark = Color(0xFFFF4144);
  /// Erreur, texte (messages, étiquettes), clair (5,4:1 sur fond teinté).
  static const colorStatusDangerInkLight = Color(0xFFA8121A);
  /// Erreur, texte, sombre (4,6:1 sur fond teinté).
  static const colorStatusDangerInkDark = Color(0xFFFF5C5F);
  /// Texte sur fond d'erreur, clair (4,8:1).
  static const colorStatusDangerOnLight = Color(0xFFFFFFFF);
  /// Texte sur fond d'erreur, sombre.
  static const colorStatusDangerOnDark = Color(0xFF2A0805);
  /// Erreur, fond teinté d'un message, clair : rouge pâle. Texte 12,3:1, encre d'erreur 6,1:1.
  static const colorStatusDangerTintLight = Color(0xFFFCE1E1);
  /// Erreur, fond teinté d'un message, sombre : rouge très sombre. Texte 14,5:1, encre 6:1.
  static const colorStatusDangerTintDark = Color(0xFF2C0B0C);
  /// Info, fond teinté d'un message (bandeau, dialogue), clair : bleu très pâle. Texte courant 13:1, accent 4,6:1. Pastille et bouton : l'accent.
  static const colorStatusInfoTintLight = Color(0xFFE3EFFD);
  /// Info, fond teinté d'un message, sombre : bleu nuit (carte d'accueil). Texte 14,7:1, accent 5,7:1.
  static const colorStatusInfoTintDark = Color(0xFF021627);
  /// Neutre : état inactif (« Terminé »), icône grisée, clair.
  static const colorStatusNeutralLight = Color(0xFF666A71);
  /// Neutre : état inactif, sombre.
  static const colorStatusNeutralDark = Color(0xFF9A9DA4);
  /// Couleur de base du verre, clair : blanc.
  static const colorGlassTintLight = Color(0xFFFFFFFF);
  /// Couleur de base du verre, sombre : bleu-ardoise.
  static const colorGlassTintDark = Color(0xFF8CA5D7);
  /// Bordure et reflet du verre, clair : blanc.
  static const colorGlassHighlightLight = Color(0xFFFFFFFF);
  /// Bordure, reflet, filets et contours, sombre : bleu pâle.
  static const colorGlassHighlightDark = Color(0xFFAAC3F0);
  /// Or de signature, clair : jaune vif. Filet de la rubrique active, compteurs, étoile des favoris.
  static const colorSignatureFillLight = Color(0xFFFEC600);
  /// Or de signature, sombre.
  static const colorSignatureFillDark = Color(0xFFFEC600);
  /// Texte sur l'or de signature, clair (8,1:1).
  static const colorSignatureOnLight = Color(0xFF23262B);
  /// Texte sur l'or de signature, sombre (9,9:1).
  static const colorSignatureOnDark = Color(0xFF14171A);
  /// Fond des bulles d'aide (clair), texte blanc.
  static const colorTooltipLight = Color(0xEE23262B);
  /// Fond des bulles d'aide (sombre), texte blanc.
  static const colorTooltipDark = Color(0xF22B2E33);
  /// Remplissage blanc du verre (clair).
  static const opacityGlassFillLight = 0.52;
  /// Remplissage du verre (sombre), couleur glass.tint.
  static const opacityGlassFillDark = 0.08;
  /// Verre au premier plan : dialogues (clair).
  static const opacityGlassFillStrongLight = 0.78;
  /// Verre au premier plan : dialogues (sombre).
  static const opacityGlassFillStrongDark = 0.14;
  /// Verre teinté d'une couleur (clair).
  static const opacityGlassTintLight = 0.18;
  /// Verre teinté d'une couleur (sombre).
  static const opacityGlassTintDark = 0.22;
  /// Bordure lumineuse blanche du verre (clair).
  static const opacityGlassBorderLight = 0.75;
  /// Bordure lumineuse du verre (sombre), couleur glass.highlight.
  static const opacityGlassBorderDark = 0.16;
  /// Opacité du fond avec la fenêtre native (macOS, clair) : 1 = opaque, le bureau ne transparaît pas. Baisser pour retrouver le flou natif.
  static const opacityBackgroundTranslucentLight = 1.0;
  /// Idem en sombre.
  static const opacityBackgroundTranslucentDark = 1.0;
  /// Flou d'arrière-plan du verre (sigma).
  static const blurGlass = 24.0;
  /// Champs de saisie, menus, éléments de liste.
  static const radiusControl = 10.0;
  /// Panneaux de liste groupée.
  static const radiusGroup = 14.0;
  /// Sections de page (réglages).
  static const radiusSection = 16.0;
  /// Barre latérale flottante.
  static const radiusSidebar = 18.0;
  /// Dialogues.
  static const radiusDialog = 20.0;
  /// Grand titre (rare).
  static const fontSizeHeadline = 22.0;
  /// Titre de page, dans la barre d'outils.
  static const fontSizeTitle = 17.0;
  /// Titres de section et de dialogue.
  static const fontSizeSubtitle = 14.0;
  /// Texte courant (taille macOS standard).
  static const fontSizeBody = 13.0;
  /// Sous-titres, aides, textes secondaires.
  static const fontSizeBodySmall = 12.0;
  /// En-têtes de groupe, légendes.
  static const fontSizeCaption = 11.5;
  /// Étiquettes de statut.
  static const fontSizeMicro = 11.0;
  /// Hauteur des contrôles : boutons, champs de saisie, segments. Alignée sur le champ de saisie.
  static const sizeControl = 38.0;
  /// Zone de l'icône brute (sans pastille) des lignes de liste.
  static const sizeListIcon = 30.0;
  /// Largeur de l'interrupteur (AppSwitch) ; la hauteur suit (Material : 52 × 32 ; ici réduit à l'échelle).
  static const sizeSwitchWidth = 50.0;
  /// Icônes de bouton et de navigation.
  static const sizeIcon = 18.0;
  /// Largeur de la barre latérale.
  static const sizeSidebarWidth = 210.0;
  /// Hauteur de la barre d'outils native macOS (unifiée).
  static const sizeToolbar = 52.0;
  /// Hauteur de la barre de titre d'une page.
  static const sizePageToolbar = 40.0;
  static const spaceXs = 4.0;
  static const spaceS = 8.0;
  static const spaceM = 12.0;
  static const spaceL = 16.0;
  static const spaceXl = 20.0;
}

/// Valeurs de la famille mobile : socle + surcharges de tokens/tokens.mobile.json
/// (voir docs/regles-ux-ui-mobile.md).
abstract final class TokensMobile {
  /// Bleu d'accent, thème clair mobile : le même bleu vif pour les icônes, les liens, les boutons texte et les aplats (homogène, demande du propriétaire, comme iOS). 3,5:1 sur blanc et 3,2:1 sur le fond : assez pour une icône ou un contrôle (3:1), sous les 4,5:1 du petit texte, compromis accepté par le propriétaire. DiRecLy #52, reprise du 28/11/2026 (2), inspiration Réglages d'iOS, maquette I2 ; avant #0064DC (0.11.0), #0070E0 (essai 0.12.0).
  static const colorAccentLight = Color(0xFF0088FF);
  /// Bleu électrique, thème sombre (bleu vif de Saracroche). 5,2:1 sur le fond ardoise.
  static const colorAccentDark = Color(0xFF0091FF);
  /// Texte et icônes sur l'accent, thème clair (5,5:1).
  static const colorOnAccentLight = Color(0xFFFFFFFF);
  /// Texte et icônes sur l'accent, thème sombre (5,5:1).
  static const colorOnAccentDark = Color(0xFF08162E);
  /// Fond d'appli mobile, haut (clair) : gris très clair neutre, celui des Réglages d'iOS ; les cartes blanc pur s'en détachent par leur seul remplissage. DiRecLy #52, reprise du 28/11/2026 (2), inspiration Réglages d'iOS, maquette I2 ; avant #F9FAFB (0.11.0), blanc pur (essai 0.12.0, cartes et fond se confondaient).
  static const colorBackgroundLightTop = Color(0xFFF2F2F7);
  /// Fond d'appli mobile, bas (clair) : le même gris que le haut, sans dégradé.
  static const colorBackgroundLightBottom = Color(0xFFF2F2F7);
  /// Fond d'appli mobile, haut du dégradé (sombre) : ardoise très foncée.
  static const colorBackgroundDarkTop = Color(0xFF090B0E);
  /// Fond d'appli mobile, bas du dégradé (sombre) : ardoise bleutée (0.7.0 : #1D232D assombri, la partie claire du dégradé était trop présente).
  static const colorBackgroundDarkBottom = Color(0xFF171C24);
  /// Surfaces opaques (menus, sélecteurs), clair mobile : blanc pur, comme les cartes. Avant #F8FAFC.
  static const colorSurfaceLight = Color(0xFFFFFFFF);
  /// Surfaces opaques (menus, sélecteurs), sombre.
  static const colorSurfaceDark = Color(0xFF262B35);
  /// Texte courant et titres, clair mobile : noir (21,0:1 sur blanc), comme iOS. DiRecLy #52, reprise du 28/11/2026 (2), inspiration Réglages d'iOS, maquette I2 ; avant #18202C.
  static const colorInkLight = Color(0xFF000000);
  /// Texte courant et titres, sombre : sable clair.
  static const colorInkDark = Color(0xFFE8E6E1);
  /// Texte secondaire, clair mobile : gris neutre (5,2:1 sur blanc, 4,7:1 sur le fond). Avant #525D6E.
  static const colorInkMutedLight = Color(0xFF6C6C70);
  /// Texte secondaire, sombre (7,1:1 sur le fond).
  static const colorInkMutedDark = Color(0xFFA9ABB0);
  /// Succès, teinte vive (pastilles, icônes, fonds teintés), clair : vert franc de Saracroche.
  static const colorStatusSuccessFillLight = Color(0xFF36C759);
  /// Succès, teinte vive, sombre : vert franc de Saracroche.
  static const colorStatusSuccessFillDark = Color(0xFF2ED158);
  /// Succès, texte (étiquettes) sur fond teinté, clair (4,9:1).
  static const colorStatusSuccessInkLight = Color(0xFF0D6E2C);
  /// Succès, texte, sombre (6,3:1 sur fond teinté).
  static const colorStatusSuccessInkDark = Color(0xFF2ED158);
  /// Attention, teinte vive, clair : jaune vif de l'interrupteur Saracroche (même or que la signature).
  static const colorStatusWarningFillLight = Color(0xFFFEC600);
  /// Attention, teinte vive, sombre.
  static const colorStatusWarningFillDark = Color(0xFFFEC600);
  /// Attention, texte clair : posé sur l'étiquette jaune pleine (7,3:1). Brun foncé, plus lisible que le brun clair sur fond teinté.
  static const colorStatusWarningInkLight = Color(0xFF4A3600);
  /// Attention, texte, sombre (7,7:1 sur fond teinté).
  static const colorStatusWarningInkDark = Color(0xFFFEC600);
  /// Attention, fond teinté d'un message, clair : jaune pâle. Texte 13,6:1, encre d'attention 10,4:1.
  static const colorStatusWarningTintLight = Color(0xFFFFF3C2);
  /// Attention, fond teinté d'un message, sombre : brun-jaune très sombre. Texte 12,7:1, encre 10:1.
  static const colorStatusWarningTintDark = Color(0xFF2A2200);
  /// Erreur, teinte vive (boutons destructifs, bordures, icônes), clair : le rouge de Saracroche #FF383C assombri pour tenir 4,5:1 avec du texte blanc.
  static const colorStatusDangerFillLight = Color(0xFFE5262B);
  /// Erreur, teinte vive, sombre : rouge de Saracroche.
  static const colorStatusDangerFillDark = Color(0xFFFF4144);
  /// Erreur, texte (messages, étiquettes), clair (5,4:1 sur fond teinté).
  static const colorStatusDangerInkLight = Color(0xFFA8121A);
  /// Erreur, texte, sombre (4,6:1 sur fond teinté).
  static const colorStatusDangerInkDark = Color(0xFFFF5C5F);
  /// Texte sur fond d'erreur, clair (4,8:1).
  static const colorStatusDangerOnLight = Color(0xFFFFFFFF);
  /// Texte sur fond d'erreur, sombre.
  static const colorStatusDangerOnDark = Color(0xFF2A0805);
  /// Erreur, fond teinté d'un message, clair : rouge pâle. Texte 12,3:1, encre d'erreur 6,1:1.
  static const colorStatusDangerTintLight = Color(0xFFFCE1E1);
  /// Erreur, fond teinté d'un message, sombre : rouge très sombre. Texte 14,5:1, encre 6:1.
  static const colorStatusDangerTintDark = Color(0xFF2C0B0C);
  /// Info, fond teinté d'un message (bandeau, dialogue), clair : bleu très pâle. Texte courant 13:1, accent 4,6:1. Pastille et bouton : l'accent.
  static const colorStatusInfoTintLight = Color(0xFFE3EFFD);
  /// Info, fond teinté d'un message, sombre : bleu nuit (carte d'accueil). Texte 14,7:1, accent 5,7:1.
  static const colorStatusInfoTintDark = Color(0xFF021627);
  /// Neutre : état inactif (« Terminé »), icône grisée, clair.
  static const colorStatusNeutralLight = Color(0xFF666A71);
  /// Neutre : état inactif, sombre.
  static const colorStatusNeutralDark = Color(0xFF9A9DA4);
  /// Couleur de base du verre, clair : blanc.
  static const colorGlassTintLight = Color(0xFFFFFFFF);
  /// Couleur de base du verre, sombre : bleu-ardoise.
  static const colorGlassTintDark = Color(0xFF8CA5D7);
  /// Bordure et reflet du verre, clair : blanc.
  static const colorGlassHighlightLight = Color(0xFFFFFFFF);
  /// Bordure, reflet, filets et contours, sombre : bleu pâle.
  static const colorGlassHighlightDark = Color(0xFFAAC3F0);
  /// Ombre et filets, clair mobile : gris neutre (l'encre des séparateurs d'iOS), employé translucide : séparateurs 10 %, contours des champs 14 %, ombre du panneau du bas, bord des panneaux de premier plan 8 %. Les cartes n'ont plus de bord. Reprise du 28/11 (2) ; avant bleu marine #1C3A6E (0.11.0), bleu #005AC8 (essai 0.12.0).
  static const colorGlassShadowLight = Color(0xFF3C3C43);
  /// Ombre du verre, sombre : noir (inchangé).
  static const colorGlassShadowDark = Color(0xFF000000);
  /// Or de signature, clair : jaune vif. Filet de la rubrique active, compteurs, étoile des favoris.
  static const colorSignatureFillLight = Color(0xFFFEC600);
  /// Or de signature, sombre.
  static const colorSignatureFillDark = Color(0xFFFEC600);
  /// Texte sur l'or de signature, clair (8,1:1).
  static const colorSignatureOnLight = Color(0xFF23262B);
  /// Texte sur l'or de signature, sombre (9,9:1).
  static const colorSignatureOnDark = Color(0xFF14171A);
  /// Fond des bulles d'aide (clair), texte blanc.
  static const colorTooltipLight = Color(0xEE23262B);
  /// Fond des bulles d'aide (sombre), texte blanc.
  static const colorTooltipDark = Color(0xF22B2E33);
  /// Bleu des aplats, thème clair mobile (bouton plein, bouton rond d'accent, segment et choix sélectionnés, coche, interrupteur, curseur) : le même que l'accent (#0088FF) ; jeton gardé à part pour pouvoir les distinguer. Texte blanc dessus 3,5:1. DiRecLy #52, reprise du 28/11/2026 (2), inspiration Réglages d'iOS, maquette I2.
  static const colorAccentFillLight = Color(0xFF0088FF);
  /// Bleu des aplats, sombre : l'accent du sombre (#0091FF), inchangé.
  static const colorAccentFillDark = Color(0xFF0091FF);
  /// Illustrations : carte du fond (clair).
  static const colorIllustrationLightBack = Color(0xFFEDF1F6);
  /// Illustrations : bordure de la carte du fond (clair).
  static const colorIllustrationLightBackBorder = Color(0xFFDCE3EC);
  /// Illustrations : carte du milieu (clair).
  static const colorIllustrationLightMid = Color(0xFFF3F6F9);
  /// Illustrations : bordure de la carte du milieu (clair).
  static const colorIllustrationLightMidBorder = Color(0xFFD5DDE7);
  /// Illustrations : carte de devant (clair).
  static const colorIllustrationLightFront = Color(0xFFFBFCFD);
  /// Illustrations : bordure de la carte de devant (clair).
  static const colorIllustrationLightFrontBorder = Color(0xFFCCD5E1);
  /// Illustrations : lignes et barres grises du contenu des cartes (clair).
  static const colorIllustrationLightSkeleton = Color(0xFFA3ACB8);
  /// Illustrations : carte du fond (sombre).
  static const colorIllustrationDarkBack = Color(0xFF10151C);
  /// Illustrations : bordure de la carte du fond (sombre).
  static const colorIllustrationDarkBackBorder = Color(0xFF232B37);
  /// Illustrations : carte du milieu (sombre).
  static const colorIllustrationDarkMid = Color(0xFF151B24);
  /// Illustrations : bordure de la carte du milieu (sombre).
  static const colorIllustrationDarkMidBorder = Color(0xFF2C3441);
  /// Illustrations : carte de devant (sombre).
  static const colorIllustrationDarkFront = Color(0xFF1A2029);
  /// Illustrations : bordure de la carte de devant (sombre).
  static const colorIllustrationDarkFrontBorder = Color(0xFF34404F);
  /// Illustrations : lignes et barres grises du contenu des cartes (sombre).
  static const colorIllustrationDarkSkeleton = Color(0xFF6F7D90);
  /// Titre de page, début du dégradé (clair) : le bleu d'accent (uni en clair : début et fin identiques). Avant #00479E.
  static const colorPageTitleLightFrom = Color(0xFF0088FF);
  /// Titre de page, fin du dégradé (clair) : le bleu d'accent. Avant #0F7FE6.
  static const colorPageTitleLightTo = Color(0xFF0088FF);
  /// Titre de page, début du dégradé (sombre) : l'accent, à gauche.
  static const colorPageTitleDarkFrom = Color(0xFF0091FF);
  /// Titre de page, fin du dégradé (sombre) : bleu ciel, à droite.
  static const colorPageTitleDarkTo = Color(0xFF62C8FF);
  /// Fond des éléments flottants sur une carte ou un contenu plein écran, clair (blanc bleuté à ~90 % : pas de flou fiable avant Android 12, la lisibilité vient de l'opacité).
  static const colorOverlayFillLight = Color(0xE6F8FAFC);
  /// Idem, sombre (ardoise à ~88 %).
  static const colorOverlayFillDark = Color(0xE01D232D);
  /// Bordure des éléments flottants, clair : liseré discret de la couleur du texte (bleu-nuit) à ~16 %, légèrement plus foncé que le fond. Une bordure blanche formait un anneau épais sur un fond clair.
  static const colorOverlayBorderLight = Color(0x2918202C);
  /// Bordure des éléments flottants, sombre (bleu pâle à 18 %).
  static const colorOverlayBorderDark = Color(0x2EAAC3F0);
  /// Carte d'accueil teintée (HeroCard), clair : bleu très pâle, comme la carte d'état de Saracroche.
  static const colorHeroFillLight = Color(0xFFD9EAFD);
  /// Carte d'accueil teintée, sombre : bleu nuit.
  static const colorHeroFillDark = Color(0xFF021627);
  /// Pastille d'icône de la carte d'accueil (HeroCard), clair : le bleu des aplats (accentFill) ; décoratif, l'icône blanche reste lisible. Avant #007AFF.
  static const colorHeroBadgeLight = Color(0xFF0088FF);
  /// Pastille d'icône de la carte d'accueil, sombre : l'accent.
  static const colorHeroBadgeDark = Color(0xFF0091FF);
  /// Bandeau d'instruction sur une carte (direction de navigation), clair : l'accent à ~94 %, texte onAccent.
  static const colorBannerLight = Color(0xF00088FF);
  /// Bandeau d'instruction, sombre : accent à ~90 %, texte onAccent.
  static const colorBannerDark = Color(0xE60091FF);
  /// Tracé / progression d'un itinéraire, clair.
  static const colorRouteLineLight = Color(0xFF4DB8FF);
  /// Tracé / progression d'un itinéraire, sombre.
  static const colorRouteLineDark = Color(0xFF4DB8FF);
  /// Contour du tracé et de sa barre de progression, clair : gris moyen translucide (blanc invisible sur carte claire).
  static const colorRouteCasingLight = Color(0xB3707070);
  /// Contour du tracé, sombre : blanc.
  static const colorRouteCasingDark = Color(0xFFFFFFFF);
  /// Verre des cartes (clair, mobile) : blanc à 90 % (socle : 52 % ; 70 % au premier essai, les bords se fondaient dans le fond), pour que la carte se détache du fond gris-bleu (thème clair « Glacier sur fond net », DiRecLy #52, 27/11/2026).
  static const opacityGlassFillLight = 0.9;
  /// Remplissage du verre (sombre), couleur glass.tint.
  static const opacityGlassFillDark = 0.08;
  /// Verre au premier plan : feuilles basses, panneaux et dialogues (clair, mobile), blanc à 65 % avec le flou (socle : 78 %) : le contenu qui passe dessous se devine, comme en sombre (86 % au premier essai : presque opaque, demande du propriétaire 27/11/2026).
  static const opacityGlassFillStrongLight = 0.65;
  /// Verre au premier plan : feuilles basses et panneaux (sombre), un peu plus sombre qu'au socle (0,14) sur mobile. Demande du propriétaire de DiRecLy, 22/11/2026.
  static const opacityGlassFillStrongDark = 0.09;
  /// Verre teinté d'une couleur (clair).
  static const opacityGlassTintLight = 0.18;
  /// Verre teinté d'une couleur (sombre).
  static const opacityGlassTintDark = 0.22;
  /// Bord blanc du verre (clair, mobile) : sert aux verres teintés ; les cartes et panneaux clairs du mobile ont à la place un bord color.glass.shadow à 16 % (le liseré blanc ressortait en trait clair sur les côtés).
  static const opacityGlassBorderLight = 1.0;
  /// Bordure lumineuse du verre (sombre), couleur glass.highlight.
  static const opacityGlassBorderDark = 0.16;
  /// Opacité du fond avec la fenêtre native (macOS, clair) : 1 = opaque, le bureau ne transparaît pas. Baisser pour retrouver le flou natif.
  static const opacityBackgroundTranslucentLight = 1.0;
  /// Idem en sombre.
  static const opacityBackgroundTranslucentDark = 1.0;
  /// Flou d'arrière-plan du verre (sigma).
  static const blurGlass = 24.0;
  /// Champs de saisie, segments, éléments de liste (desktop : 10).
  static const radiusControl = 12.0;
  /// Cartes de liste groupée (desktop : 14).
  static const radiusGroup = 20.0;
  /// Cartes de page / de réglages (desktop : 16). Valeur validée sur maquette.
  static const radiusSection = 20.0;
  /// Barre latérale flottante.
  static const radiusSidebar = 18.0;
  /// Dialogues et feuilles basses (desktop : 20).
  static const radiusDialog = 24.0;
  /// Grand titre d'écran (rare), comme Saracroche.
  static const fontSizeHeadline = 34.0;
  /// Titre de carte large, de feuille (desktop : 17). Les titres de page ont leur propre style : voir pageTitle.
  static const fontSizeTitle = 28.0;
  /// Titres de carte et de dialogue (desktop : 14).
  static const fontSizeSubtitle = 19.0;
  /// Texte courant et libellés de contrôles (desktop : 13). 16 jugé trop petit sur les textes secondaires.
  static const fontSizeBody = 17.0;
  /// Sous-titres de ligne, aides, textes secondaires (desktop : 12).
  static const fontSizeBodySmall = 14.0;
  /// En-têtes de groupe, légendes (desktop : 11,5).
  static const fontSizeCaption = 13.0;
  /// Étiquettes de statut, unités (km/h) (desktop : 11).
  static const fontSizeMicro = 12.0;
  /// Titre de page, en haut de l'écran, en Kaushan Script (une seule graisse, jamais de gras) avec un dégradé léger (color.pageTitle). Les hampes demandent une hauteur de ligne de 1,1.
  static const fontSizePageTitle = 32.0;
  /// Hauteur des contrôles tactiles : boutons capsule, champs, segments (desktop : 38). Cible tactile minimale.
  static const sizeControl = 48.0;
  /// Zone de l'icône brute d'une ligne de liste (desktop : 30 ; l'icône mobile est plus grande à l'écran mais sans zone dédiée).
  static const sizeListIcon = 24.0;
  /// Largeur de l'interrupteur ; hauteur 28, pouce 22.
  static const sizeSwitchWidth = 46.0;
  /// Icônes de bouton et de navigation (desktop : 18).
  static const sizeIcon = 24.0;
  /// Largeur de la barre latérale.
  static const sizeSidebarWidth = 210.0;
  /// Hauteur de la barre d'outils native macOS (unifiée).
  static const sizeToolbar = 52.0;
  /// Hauteur minimale de la bande de titre d'un écran (desktop : 40). 0.9.0 : 56 → 74 = une carte dépliable repliée (ligne de liste + 8 = 64) plus l'écart entre deux cartes (10), pour que le titre en script respire.
  static const sizePageToolbar = 74.0;
  /// Cible tactile minimale de tout élément cliquable, y compris icône seule.
  static const sizeTouchMin = 48.0;
  /// Hauteur minimale d'une ligne de liste (contrôle + 8).
  static const sizeListRow = 56.0;
  /// Hauteur de l'interrupteur.
  static const sizeSwitchHeight = 28.0;
  /// Boutons ronds flottants (enregistrer, arrêter) ou posés sur une carte / un contenu plein écran (contrôle + 8).
  static const sizeMapButton = 56.0;
  /// Coche ronde d'une ligne en mode sélection multiple (dans une zone tactile de 48).
  static const sizeSelectionMark = 22.0;
  /// Largeur de la poignée d'une feuille basse (4 de haut).
  static const sizeSheetHandle = 36.0;
  /// Largeur de la barre de progression verticale d'un trajet.
  static const sizeProgressBar = 14.0;
  /// Hauteur de la barre d'onglets flottante (capsule) : icône 24 et libellé 12 dans des onglets de 50, marge de 4.
  static const sizeTabBar = 58.0;
  static const spaceXs = 4.0;
  static const spaceS = 8.0;
  static const spaceM = 12.0;
  static const spaceL = 16.0;
  static const spaceXl = 20.0;
  /// Marge latérale de la barre d'onglets flottante (plus large que la marge d'écran, comme sur iOS) ; en bas : la marge d'écran.
  static const spaceTabBarSide = 24.0;
  /// Marge d'écran identique sur les quatre bords, y compris pour les éléments flottants sur une carte.
  static const spaceScreen = 12.0;
  /// Marge intérieure d'une carte.
  static const spaceCard = 16.0;
  /// Écart vertical entre deux cartes ou deux champs.
  static const spaceGap = 10.0;
}
