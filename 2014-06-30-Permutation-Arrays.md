I have been studying data structures this week, as part of my continuing work on [March](http://github.com/openbohemians/march). In particular I have been thinking about the more effective data structure for an ordered collection. Most language use either an [array]() or a [linked-list](). Arrays have fact access speed (typically O(1)) but poor CRUD speeds (typically O(n)). Whereas linked-lists have the opposite characteristics. So I have been considering the possibility of using a structure that falls in between these two extremes. 

The most promising (and perhaps most obvious) candidate is the binary search tree. It has reasonably good performance characteristics across the board (worst case O(log n)). As an implementation optimization concrete structure would a T*-tree (threaded T-tree).

Another possibility that I just recently discovered is the [Hashed Array Tree](http://www.drdobbs.com/database/algorithm-alley/184409965?pgno=5). It's name is a little odd considering it is has nothing to do with hashing functions, but it has a cool acronym, HAT. Regardless, it has some very nice properties such a O(1) access time and O(&sqrt;n) for CRUD operations. It also has a much smaller memory foot print than the T*-tree. Even better, it can be generalized to N dimensions (three being a good all around focal dimension) for improved performance for large data sets.

But one other idea came to mind, that I have not heard of anyone espousing before. I had been thinking about the the order of elements on a stack and how a programmer might want to reorganize them to improve the flow of [concatenative](http://en.wikipedia.org/wiki/Concatenative_programming_language) code. Naturally I thought about permutations. Later when thinking about the poor performance characteristics of inserting and deleting elements in and array, I has one of those light-bulb moments.

For an array, if an element needs to be inserted between two others, all the elements after that position will have to shifted downward in memory; and vice-versa for deletion. There are very inefficient procedures. (Makes you wonder why they haven't invented memory that can shift directly in hardware). My insight to a potential remedy for this abysmal performance was to instead track a reference permutation, a sort-of point of origin, if you will, and adjust it as necessary rather than moving anything around at all. Permutation numbers are enumerate any possible order of a collection. For example, three elements can be in any of six possible orders.

| *n* | perm. |
|-----|-------|
| 1   | 1 2 3 |
| 2   | 1 3 2 |
| 3   | 2 1 3 |
| 4   | 2 3 1 |
| 5   | 3 1 2 |
| 6   | 3 2 1 |

The permutations above are simply listed in numerical sort order, but there are a variety of formula for ordering permutations. Now, if a permutation numbers can be calculated quickly enough to serve the purposes of insertion, deletion and access, than it is a simple matter to create an array structure with superior characteristics for insertion and deletion, potentially on the order of O(1). There is one caveat to this, an over allocation strategy must used to insure enough insertion space for new elements. It will slow things down somewhat but it's amortization across all operations is relatively small.

A more serious obstruction to this idea is the size of permutation numbers. They grow at a factorial rate in proportion to the size of the collection. So, for instance, an array with just 50 items would require a 256-bit number, or so, to enumerate all it's possible permutations. This is rather huge, albeit doable. It would be nice if there were a way to limit the number of possible permutations to a workable subset, but that might not be possible without degrading performance unacceptably. But at this point, this is conjecture. The more pressing issue is to determine if it is even possible to quickly calculate these permutation numbers. In particular we need these functions:

```pascal
: perm ( int+ ) ;
: index ( int+ ) ;
: offset ( int+ ) ;

(* given a permutation number and an insertion index return the new permutation number *)
: insert_perm ( perm index offset -> perm )

(* given a permutation number and a deletion index return the new permutation number *)
: delete_perm ( perm index offset -> perm )

(* given a permutation return the corresponding sequence of ordered offsets,
   preferably this will return a stream, but an array would be acceptable    *)
: order ( perm -> stream )

(* given a permutation number and a positional index get the memory offset *)
: offset ( perm index -> offset )
```

I imagine that to do this we need to have an ordering of permutations best suited to our requirements of insertion and deletion. To ease our problem we can think in terms of a stack where every new entry will always be pushed to the top of the allocated memory, regardless of it's actual index in the collection.

We know that the insertion of element in an array will physically require the positions of all subsequent elements to shifted down a slot, and the opposite for deletion. So with regards to a permutation every entry with a value great than the index's must be incremented by one, or subtracted for deletion. 

| Insert | Index  | Perm        | New Perm    |
|--------|--------|-------------|-------------|
|        | 1      | _  1  2  3  | 1  2  3  4  |
|        | 2      | _  1  2  3  | 2  1  3  4  |
|        | 3      | _  1  2  3  | 3  1  2  4  |
|        | 4      | _  1  2  3  | 4  1  2  3  |

In the above `_` is our unallocated space. Interestingly, adding an element to the top of the array does not change the permutation number, only the size.

Numerical sort order is not however an optimal formula for the permutations because we require numbers that have a relative relationship that can be quickly calculated from one another. As it turns out, the perfect sequencing was figured out quite a long time ago. It was already known to 17th-century English [change ringers](http://en.wikipedia.org/wiki/Change_ringing). In modern times it is known as the Steinhaus–Johnson–Trotter algorithm[1][2][3]. The algorithm fits our needs because it generates an ordering on all the permutations of a given sequence with the property that any two consecutive permutations in its output differ by swapping two adjacent values.

So why does this ordering work so well for us. Because we always working from one end of the physical memory, an insertion or deletion can be thought of as sequence swaps working from the end to the target index. A simple illustration will clarify. Say we have a four element array with one unallocated slot and we wish to insert a new element into the middle. We can transition the unallocated slot into the middle of the array one step at a time, swapping adjacent elements.

    [ _ 1 2 3 4 ]  ->  [ 1 _ 2 3 4 ]  ->  [ 1 2 _ 3 4 ]

But in our case we don't want to do that with physical memory, but rather our permutation number. The Steinhaus–Johnson–Trotter algorithm makes that very simple --just add the number of places to get the new permutation, or subtract in the case of deletion. The only bit of complexity we must contend with is when we wrap around the end positions.

This covers are first two functions, `insertperm` and `deleteperm`. Now we just need to figure out the last two. These may prove more problematic, but if the `order` function can computed then the offset function can at least be created from it, albeit maybe not as fast as need. The naive way to calculate the `order` function is to generate all the possible permutation up to the given number. But this is astronomically inefficient. An array with a mere twenty elements could require a year to work out. Obviously that isn't going to work. We need a function that an deduce the sequence from the number itself.



* 1 http://mathlesstraveled.com/2013/01/03/the-steinhaus-johnson-trotter-algorithm/
* 2 http://en.wikipedia.org/wiki/Steinhaus%E2%80%93Johnson%E2%80%93Trotter_algorithm
* 3 http://www.cut-the-knot.org/Curriculum/Combinatorics/JohnsonTrotter.shtml