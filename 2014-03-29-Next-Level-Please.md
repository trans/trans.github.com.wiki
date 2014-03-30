What I want my computer to do the following:

* Authenticate id
* Manage privacy
* Tell time and keep a calendar
  * Set reminders and alarms
* Provide weather report(s)
* Map w/ Global positioning
* Messaging (Text and Email)
* Translate other languages
* Search and Surf Internet
* File Manager (Advanced)
* Play music (personal and internet stations)
* Show pictures
  * Multiple i/o Dropbox, Google Drive, Local ?

Premium modules

* Edit Photos
* Vector Drawing (has own tools interface)

## Interface

Everything should be voice driven. Voice commands are translated into a set of objectives. The user can see these objectives in simple command form and decide if it is acceptable. 

## Implementation

Each module shall be written to a shared interchange specification. 
Messages are sent via JSON (or JSONP) and results received.
Some results contain caching *functors* which perform the same function as the original call.
The cache allows light-weight functionality to be hosted cost-effectively, without bandwidth saturation.

So for example, say I want to provide a photo effect algorithm.

```
---
input:
  - uri: *.jpg *.png
  - return-type:
output:
  - File .jpg .png

