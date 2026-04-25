#include "ast.h"
#include <stdlib.h>

Node* createNode(int val) {
    Node* node = (Node*)malloc(sizeof(Node));
    node->value = val;
    node->left = node->right = NULL;
    return node;
}