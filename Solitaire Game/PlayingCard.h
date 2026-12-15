// BCSF25M_521
#pragma once
#include"ConsoleFunctions.h"
class PlayingCard {
public:
	inline const static  int DIAMOND = 0;
	inline const static  int HEART = 1;
	inline const static  int SPADE = 2;
	inline const static  int CLUB= 3;

	ConsoleFunctions cfunc; // (composition) to use in dispaly

	int rank; // 1to 13
	int suit; // spade ,diamond ,heart ,club
	char color; 

	bool faceUp;
	bool top;

public:
	PlayingCard(int rank = 0, int suit = 0);
	void display(int , int );
	bool isFaceUp(); //retunrs value of faceUp
	void setFaceUp(bool); //sets value of faceUp
	bool isTop(); //retunrs value of top
	void setTop(bool); //sets value of top
	int getSuit()const; //getter for suit value
	int getRank()const; //getter for rank value
	char getColor()const; //getter for color value
};