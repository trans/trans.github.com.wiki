# *DRAFT* Package Management is a Red Herring

Thre's really only three elemetns of any given package that calls for separation: source, configuration, and content. The reason for this separation is that source can always be replace by reinstallation of the package. Configuration and content on the other had are user created (with the obvious exeception of pristine defaults), and therefore require the additional maintenance of backups.

By strictly abiding by these divisions, packaging becomes a non-issue. It is only when more complicatioed dconstruction of a package comes into play that packaing require significant management.