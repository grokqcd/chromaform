#!/bin/bash

echo "Build redstar"
./chromaform --devel-pfaffian --mpi=no --blas=accelerate redstar
