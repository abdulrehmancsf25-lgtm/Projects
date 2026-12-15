#pragma once
#include "Deck.h"
#include "PileOfCards.h"
class Solitaire
{
private:
	Deck deckofCards;
	PileOfCards stock;
	PileOfCards waste;
	PileOfCards home[4];
	PileOfCards playingPile[7];
	ConsoleFunctions cfunc;
public:
	Solitaire();
	void Shuffle();
	void dealToPlayingPiles();
	void DisplayGame();
	point getClickedPoint(); // 3rd part 
	PileOfCards* getClickedPile(point p, int& a, int& c);

	void moveFromStock();
	void moveFromWasteToHome(int a);
	void moveFromWasteToPlayingPile(int , int );
	void moveFromPlayingPileToHome(int , int , int );
	void moveFromPlayingPileToPlayingPile(int , int , int c1, int c2);
	void moveFromHomeToPlayingPile(int , int , int );
	void Play();
	int clickedPileCard(PileOfCards& ,point& );
	bool isOnPile(PileOfCards& pile, point p, bool cascading);

	~Solitaire();
};
