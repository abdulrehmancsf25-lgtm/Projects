// BCSF25M_521
#include"Solitaire.h"
#include "sizeManage.h"
using namespace std;
int main() {
	SetConsoleSize(100, 55); // Width 100, Height 60 rows
	Solitaire S;
	S.Shuffle();
	S.dealToPlayingPiles();
	S.DisplayGame();
	S.Play();
	return 0;
}

//int main() {
//	PlayingCard c1(1, 0);
//	
//	c1.setFaceUp(1);
//	
//
//	c1.setTop(0);
//	c1.display(15, 5);
//
//	c1.setFaceUp(0);
//	c1.display(25, 5);
//
//	c1.setFaceUp(1);
//	c1.setTop(true);
//	c1.display(5, 5);
//	return 0;
//}



//Deck D1;
//PlayingCard A(0, 0);
//
//int y = 0;
//
//A = D1.Remove(0);
//A.display(0, y);
//y = y + 10;
//
//A = D1.Remove(0);
//A.display(0, 10);
//y = y + 10;
//
//A = D1.Remove(0);
//A.display(0, 20); // three cards removed
//y = y + 10;
//
//while (!D1.IsEmpty())
//{
//	A = D1.Remove(0);
//	A.display(0, y);
//	y = y + 10;
//}

////PlayingCard c1(1, 0);
	////PlayingCard c2(10, 1);
	////PlayingCard c3(11, 2);
	////PlayingCard c4(12, 3);
	//// 
	////c1.display(0,10);
	////c2.display(10, 10);
	////c3.display(20, 10);
	////c4.display(30, 10);
	// 
	//PlayingCard A(3, PlayingCard::Spade);
	//PlayingCard B(2, PlayingCard::Spade);
	//PlayingCard C(4, PlayingCard::Heart);
	//PlayingCard D(5, PlayingCard::Club);
	//PlayingCard E(3, PlayingCard::Diamond);

 //   PlayingCard temp(3, PlayingCard::Heart);

	//PileOfCards pile1(5);
	//pile1.Add(A);
	//pile1.Add(B);
	//pile1.Add(C);
	//pile1.Add(D);
	//pile1.Add(E);
	//
	//pile1.Add(temp);

	//temp = pile1.Remove();
	//temp.display(4, 10);

	//temp = pile1.Remove();
	//temp.display(14, 10);

	//temp = pile1.Remove();
	//temp.display(24, 10);

	//temp = pile1.Remove();
	//temp.display(34, 10);

	//temp = pile1.Remove();
	//temp.display(44, 10);