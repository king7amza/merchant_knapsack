// knapsack_model.h
#ifndef KNAPSACK_MODEL_H
#define KNAPSACK_MODEL_H

#pragma pack(push, 1)
struct Supplier
{
    char name[32];
    int quantity;
    int quantityPrice;
    double itemsPerCurrency;
    int purchasedQuantity;
    int purchasedQuantityPrice;
};
#pragma pack(pop)

static_assert(sizeof(Supplier) == 56, "Supplier size must be 56");

#endif // KNAPSACK_MODEL_H