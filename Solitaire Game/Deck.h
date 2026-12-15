// BCSF25M_521
#pragma once
#include"PlayingCard.h"
class Deck {
private:
	PlayingCard* deck[52];
	int size;
public:
	Deck();
	int getSize();
	bool IsEmpty();
	PlayingCard Remove(int i=0);
	~Deck();
};