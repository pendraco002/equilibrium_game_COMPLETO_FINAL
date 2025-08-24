import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/card.dart';

class CardHand extends StatefulWidget {
  final List<GameCard> cards;
  final Function(GameCard) onCardPlayed;

  const CardHand({
    super.key,
    required this.cards,
    required this.onCardPlayed,
  });

  @override
  State<CardHand> createState() => _CardHandState();
}

class _CardHandState extends State<CardHand> {
  int? _selectedCardIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Cartas Disponíveis',
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF263238),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E88E5).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${widget.cards.length}',
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E88E5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: widget.cards.isEmpty
                ? _buildEmptyState()
                : _buildCardsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.style_outlined,
            size: 48,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 12),
          Text(
            'Nenhuma carta disponível',
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Aguarde o próximo turno',
            style: GoogleFonts.roboto(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardsList() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: widget.cards.length,
      itemBuilder: (context, index) {
        final card = widget.cards[index];
        final isSelected = _selectedCardIndex == index;
        
        return Padding(
          padding: EdgeInsets.only(
            right: index < widget.cards.length - 1 ? 12 : 0,
          ),
          child: _buildCardWidget(card, index, isSelected),
        );
      },
    );
  }

  Widget _buildCardWidget(GameCard card, int index, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCardIndex = isSelected ? null : index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 160,
        transform: Matrix4.identity()
          ..scale(isSelected ? 1.05 : 1.0)
          ..translate(0.0, isSelected ? -10.0 : 0.0),
        child: Card(
          elevation: isSelected ? 8 : 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: isSelected
                ? BorderSide(color: _getCardColor(card), width: 2)
                : BorderSide.none,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white,
                  _getCardColor(card).withOpacity(0.05),
                ],
              ),
            ),
            child: Column(
              children: [
                _buildCardHeader(card),
                Expanded(
                  child: _buildCardContent(card),
                ),
                _buildCardFooter(card, isSelected),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardHeader(GameCard card) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getCardColor(card).withOpacity(0.1),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                _getCardIcon(card.type),
                color: _getCardColor(card),
                size: 20,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  card.name,
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF263238),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _buildRarityBadge(card.rarity),
            ],
          ),
          if (card.energyCost > 0) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.flash_on,
                  size: 14,
                  color: Colors.amber,
                ),
                const SizedBox(width: 4),
                Text(
                  '${card.energyCost}',
                  style: GoogleFonts.roboto(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.amber[700],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCardContent(GameCard card) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            card.description,
            style: GoogleFonts.roboto(
              fontSize: 12,
              color: const Color(0xFF546E7A),
              height: 1.3,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          if (card.flavorText != null) ...[
            const SizedBox(height: 8),
            Text(
              card.flavorText!,
              style: GoogleFonts.roboto(
                fontSize: 10,
                color: const Color(0xFF78909C),
                fontStyle: FontStyle.italic,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const Spacer(),
          _buildEffectsPreview(card),
        ],
      ),
    );
  }

  Widget _buildEffectsPreview(GameCard card) {
    if (card.effects.isEmpty) return const SizedBox.shrink();

    final effect = card.effects.entries.first;
    final isPositive = effect.value.change > 0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: (isPositive ? Colors.green : Colors.red).withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPositive ? Icons.trending_up : Icons.trending_down,
            size: 12,
            color: isPositive ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 4),
          Text(
            '${isPositive ? '+' : ''}${effect.value.change.toStringAsFixed(1)}',
            style: GoogleFonts.roboto(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isPositive ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardFooter(GameCard card, bool isSelected) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      child: isSelected
          ? ElevatedButton(
              onPressed: () => _playCard(card),
              style: ElevatedButton.styleFrom(
                backgroundColor: _getCardColor(card),
                foregroundColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
              child: Text(
                'Jogar',
                style: GoogleFonts.roboto(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : Text(
              'Toque para selecionar',
              style: GoogleFonts.roboto(
                fontSize: 11,
                color: const Color(0xFF78909C),
              ),
              textAlign: TextAlign.center,
            ),
    );
  }

  Widget _buildRarityBadge(CardRarity rarity) {
    final color = _getRarityColor(rarity);
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Color _getCardColor(GameCard card) {
    if (card.color != null) {
      try {
        return Color(int.parse(card.color!.replaceFirst('#', '0xFF')));
      } catch (e) {
        // Fallback para cor padrão se a cor não for válida
      }
    }

    switch (card.type) {
      case CardType.action:
        return const Color(0xFF2196F3);
      case CardType.hormone:
        return const Color(0xFF4CAF50);
      case CardType.organ:
        return const Color(0xFF9C27B0);
      case CardType.response:
        return const Color(0xFFFF9800);
      case CardType.event:
        return const Color(0xFFFF5722);
    }
  }

  IconData _getCardIcon(CardType type) {
    switch (type) {
      case CardType.action:
        return Icons.play_arrow;
      case CardType.hormone:
        return Icons.science;
      case CardType.organ:
        return Icons.favorite;
      case CardType.response:
        return Icons.autorenew;
      case CardType.event:
        return Icons.warning;
    }
  }

  Color _getRarityColor(CardRarity rarity) {
    switch (rarity) {
      case CardRarity.common:
        return Colors.grey;
      case CardRarity.uncommon:
        return Colors.green;
      case CardRarity.rare:
        return Colors.blue;
      case CardRarity.epic:
        return Colors.purple;
      case CardRarity.legendary:
        return Colors.orange;
    }
  }

  void _playCard(GameCard card) {
    widget.onCardPlayed(card);
    setState(() {
      _selectedCardIndex = null;
    });
  }
}

