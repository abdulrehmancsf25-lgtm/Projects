#include <iostream>
#include <cstdlib>
#include "Solitaire.h"
#include "PlayingCard.h"
using namespace std;

Solitaire::Solitaire() : stock(52), waste(52),
home{ PileOfCards(13), PileOfCards(13), PileOfCards(13), PileOfCards(13) },
playingPile{ PileOfCards(19), PileOfCards(19), PileOfCards(19), PileOfCards(19),
			 PileOfCards(19), PileOfCards(19), PileOfCards(19) }
{
	this->stock.setStartPt(4, 2);
	this->waste.setStartPt(16, 2);
	int x = 40;
	for (int i = 0; i < 4; i++) {
		this->home[i].setStartPt(x, 2);
		x += 12;
	}
	for (int i = 0; i < 7; i++) {
		this->playingPile[i].setStartPt(4 + (i * 12), 10);
	}
}

void Solitaire::Shuffle() {
	int i;
	while (!deckofCards.IsEmpty())
	{
		i = rand() % deckofCards.getSize();
		PlayingCard c = deckofCards.Remove(i);
		c.setFaceUp(false);
		stock.Add(c);
	}
}

void Solitaire::dealToPlayingPiles() {
	for (int i = 0; i < 7; i++) {
		for (int j = 0; j < i + 1; j++) {
			PlayingCard c = stock.Remove();
			c.setFaceUp(j == i); // if last card of playing pile, face up
			this->playingPile[i].Add(c);
		}
	}
}

Solitaire::~Solitaire() {}

void Solitaire::DisplayGame() {
	static int prevMaxHeight = 18; 
	int currentMaxHeight = 6;

	for (int i = 0; i < 7; i++) {
		if (!this->playingPile[i].IsEmpty()) {
			int h = (this->playingPile[i].getTop() * 2) + 6;
			if (h > currentMaxHeight)
				currentMaxHeight = h;
		}
	}

	int clearHeight = (currentMaxHeight > prevMaxHeight) ? currentMaxHeight : prevMaxHeight;
	prevMaxHeight = currentMaxHeight;

	this->stock.SimpleDisplay();
	this->waste.SimpleDisplay();
	for (int i = 0; i < 4; i++)
		this->home[i].SimpleDisplay();
	for (int i = 0; i < 7; i++)
		this->playingPile[i].CascadingDisplay(clearHeight);

	cfunc.SetCursorAt(0, 0);
}
point Solitaire::getClickedPoint() {
	point p;
	while (true) {
		cfunc.DetectEvent();
		if (cfunc.IsMouseLeftClickEvent(p))
			return p;
	}
}

PileOfCards* Solitaire::getClickedPile(point p, int& a, int& c) {
	a = -1;
	c = -1;
	if (isOnPile(stock, p, false)) // stock
	{
		c = stock.getTop();
		return &stock;
	}
	if (isOnPile(waste, p, false)) // waste 
	{
		c = waste.getTop();
		return &waste;
	}

	for (int i = 0; i < 4; i++) // home piles
		if (isOnPile(home[i], p, false)) {
			a = i;
			c = home[i].getTop();
			return &home[i];
		}

	for (int i = 0; i < 7; i++) // playing piles
		if (isOnPile(playingPile[i], p, true)) {
			a = i;
			if (!playingPile[i].IsEmpty()) {
				c = (p.y - playingPile[i].getStartPt().y) / 2;
				if (c > playingPile[i].getTop())
					c = playingPile[i].getTop();
			}
			return &playingPile[i];
		}

	return nullptr; // if click is not on any of piles
}

bool Solitaire::isOnPile(PileOfCards& pile, point p, bool cascading) {
	point s = pile.getStartPt();
	int rows = (cascading && !pile.IsEmpty()) ? pile.getTop() * 2 : 0;
	return p.x >= s.x && p.x <= s.x + 7 &&
		p.y >= s.y && p.y <= s.y + rows + 5; // empty pile
}

 // i have to check in all moves that if i am moving a card from 
// waste -> home 
// waste -> playingPile
// playingPile -> playingPile
// playingPile -> home
// home -> playing Pile

void Solitaire::moveFromStock() { // take care of face UP only
	if (this->stock.IsEmpty() && this->waste.IsEmpty())
		return;
	else if (this->stock.IsEmpty()) { // moving waste cards to stock
		int size = waste.getTop();
		for (int i = size; i >= 0; i--) {
		 PlayingCard temp = this->waste.Remove();
		 temp.faceUp = false;
		 this->stock.Add(temp);
		}
	}
	else { // moving a card from stock to waste
		PlayingCard temp= this->stock.Remove();
		temp.faceUp = true;
		this->waste.Add(temp);
	}
}
void Solitaire::moveFromWasteToHome(int a) { // no check of  legal move here
	if (this->waste.IsEmpty())
		return;
	else if (waste.Peek().rank == 1 && this->home[a].IsEmpty()) { // A of Piles
		PlayingCard temp = this->waste.Remove();
		// for safety
		temp.faceUp = true;
		this->home[a].Add(temp);
	}
	// both suit must match
	// waste card -1 == home pile card rank
	else if ((this->waste.Peek().suit == this->home[a].Peek().suit) && (this->waste.Peek().rank - 1 == this->home[a].Peek().rank)) {
		PlayingCard temp = this->waste.Remove();
		// for safety
		temp.faceUp = true;
		this->home[a].Add(temp);
	}
}
void Solitaire::moveFromWasteToPlayingPile(int a, int c) {
	if (this->waste.IsEmpty())
		return;
	else if (this->waste.Peek().rank == 13 && this->playingPile[a].IsEmpty()) {
		PlayingCard temp = this->waste.Remove();
		this->playingPile[a].Add(temp);
	}
	else if (c == this->playingPile[a].getTop()) {
		if ((this->playingPile[a].Peek().color != this->waste.Peek().color) &&
			(this->playingPile[a].Peek().rank - 1 == this->waste.Peek().rank)) {
			PlayingCard temp = this->waste.Remove();
			this->playingPile[a].Add(temp);
		}
	}
}

void Solitaire::moveFromPlayingPileToHome(int a, int b, int c) {
	if (this->playingPile[a].IsEmpty() || c != this->playingPile[a].getTop())
		return;

	if (this->home[b].IsEmpty() && this->playingPile[a].Peek().rank == 1) {
		PlayingCard temp = this->playingPile[a].Remove();
		this->home[b].Add(temp);
	}
	else if (!this->home[b].IsEmpty() &&
		(this->playingPile[a].Peek().suit == this->home[b].Peek().suit) &&
		(this->playingPile[a].Peek().rank - 1 == this->home[b].Peek().rank)) {
		PlayingCard temp = this->playingPile[a].Remove();
		this->home[b].Add(temp);
	}
}
void Solitaire::moveFromPlayingPileToPlayingPile(int a, int b, int c1, int c2) {
	if (a == b || this->playingPile[a].IsEmpty() || c1 < 0)
		return;
	if (!this->playingPile[a].viewCard(c1).isFaceUp())
		return;
	if (this->playingPile[b].getTop() != c2)
		return;

	bool validEmptyMove = this->playingPile[b].IsEmpty() &&
		(this->playingPile[a].viewCard(c1).rank == 13);

	bool validNonEmptyMove = !this->playingPile[b].IsEmpty() &&
		(this->playingPile[a].viewCard(c1).color != this->playingPile[b].Peek().color) &&
		(this->playingPile[a].viewCard(c1).rank + 1 == this->playingPile[b].Peek().rank);

	if (validEmptyMove || validNonEmptyMove) {
		int size = this->playingPile[a].getTop();
		PileOfCards helper(size - c1 + 1);

		while (this->playingPile[a].getTop() >= c1) {
			PlayingCard temp = this->playingPile[a].Remove();
			helper.Add(temp);
		}
		while (!helper.IsEmpty()) {
			PlayingCard temp = helper.Remove();
			temp.faceUp = true;
			this->playingPile[b].Add(temp);
		}
	}
}

void Solitaire::moveFromHomeToPlayingPile(int a, int b, int c) {
	if (this->home[a].IsEmpty())
		return;

	if (this->playingPile[b].IsEmpty() && this->home[a].Peek().rank == 13) {
		PlayingCard temp = this->home[a].Remove();
		this->playingPile[b].Add(temp);
	}
	else if (!this->playingPile[b].IsEmpty() && c == this->playingPile[b].getTop()) {
		if ((this->home[a].Peek().color != this->playingPile[b].Peek().color) &&
			(this->home[a].Peek().rank + 1 == this->playingPile[b].Peek().rank)) {
			PlayingCard temp = this->home[a].Remove();
			this->playingPile[b].Add(temp);
		}
	}
}

void Solitaire::Play() {
	while (true) {
		 // DISPLAY 
		this->DisplayGame();
		// NOW CHECK FOR GAME COMPLETION
		if (this->stock.IsEmpty() && this->waste.IsEmpty()) {
			bool checkWin = true;
			for (int i = 0; i < 8; i++) {
				if (!this->playingPile[i].IsEmpty()) {
					checkWin = false;
					break;
				}
			}
			if (checkWin) {
				cfunc.SetCursorAt(0, 0);
				cout << "YOU WON!";
				cfunc.SetCursorAt(0, 105);  // for terminal closing statement
				break;
			}
		}
		point p1 = this -> getClickedPoint();
		int a = -1; int c = -1;
		PileOfCards* firstPile = getClickedPile(p1, a, c);

		while (firstPile == NULL) { // if first click is in valid for pile1
			cfunc.SetCursorAt(0, 0);
			cout << "Invalid Move!";
			p1 = this->getClickedPoint();
			firstPile = getClickedPile(p1, a, c);
		}
		cfunc.SetCursorAt(0, 0);
		cout << "                 "; // to clear message

		// 6 CASES
		if (firstPile == &this->stock) { // CASE 1
			this->moveFromStock();
		}
		else { // now check for second pile
			point p2 = this->getClickedPoint();
			int a2 = -1; int c2 = -1;
			PileOfCards* secondPile = getClickedPile(p2, a2, c2);

			while (secondPile == NULL) { // if first click is in valid for pile2
				cfunc.SetCursorAt(0, 0);
				cout << "Invalid Move!";
				p2 = this->getClickedPoint();
				secondPile = getClickedPile(p2, a2, c2);
			}
			cfunc.SetCursorAt(0, 0);
			cout << "                 "; // to clear message
			 // NOW CHECK 5 CASES 
			if (firstPile == &this->waste) {
				// CASE 2  
				 // waste to any home
				for (int i = 0; i < 4; i++) {
					if (secondPile == &this->home[i]) {
						this->moveFromWasteToHome(a2);
						break;
					}
				 }
				// CASE 3										// no continue statemnt (skip) add later
				// waste to playingPile
				for (int i = 0; i < 7; i++) {
					if (secondPile == &this->playingPile[i]) {
						this->moveFromWasteToPlayingPile(a2, c2);
						break;
					}
				}
				
			}
			else {
				  // first pile is neither stock not waste 
				// from playing PILE 
				for (int i = 0; i < 7; i++) {
					if (firstPile == &this->playingPile[i]) {
						// CASE 4 
						// playing Pile to HOME
						for (int j = 0; j < 4; j++) {
							if (secondPile == &this->home[j]) {
								this->moveFromPlayingPileToHome(a, a2, c); 
								break;
							}
						}
						// CASE 5 
						// playing Pile to playing Pile
						for (int j = 0; j < 7; j++) {
							if (secondPile == &this->playingPile[j]) {
								this->moveFromPlayingPileToPlayingPile(a, a2, c, c2);
								break;
							}
						}
						break;
					}
				  }
				// last case from home to playing pile
				for (int i = 0; i < 4; i++) {
					if (firstPile == &this->home[i]) {
						for (int j = 0; j < 7; j++) {
							if (secondPile == &this->playingPile[j]) {
								this->moveFromHomeToPlayingPile(a, a2, c2);
								break;
							}
						}
						break;
					}
				}
			}
		}



	 }
}