Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221618;
	b=oDTrbW6WVf+bbrIWYThUyVIbzZdE29Yxyftpz3CN/TObuA4he45+f/0EMGuESqs2GDqX
	 Z2t9zpaiP1JLCFYet3NsHfIYFp2mJPoZMgwO/qRuD5HZBcKCzV59fpitUa+23F96A1lkr
	 cD0BPx5JnTI8NnJp7FNGoMUp57lPfaBCto68sMl6qcB7aKpaoeOn4zRT1B+5BkE0dfUfI
	 JaWLQoKc6aPPh31v3UM/UTTdXacKUAM/dWOHupSNgaa661sOFFYGQcbgVLvWiFqXWBQtD
	 uduxlNsSw+wnBt9D/5DV6A6OSFHQF7172BumfyP5nVmdXgL2Qad6LT8cEMQB1eYp6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nbcJxGzO6xoYB917hncZJ8RyVIfG01upGh6afkNLXac=;
	b=Jj7VuxuzDOLJaZ+YPvNWdXyFy5WVOc9FjfXfqghWWk7Dhv0Cn2ZrUobN43g6YvvUlr+/
	 1KtWB3KQ1GKngu5LSZUnsIV7TrGK89tuOMq7BVLVKAc71jGEiRbpfmY4CCXrwMC0Vjxq/
	 TClYg2ZNdykm4S3SLgCoBi1dzO/RZQ/3Y/8c/4P6JTBBw3mP04hPUsGrwyhjEBAOf5VYH
	 1i2j8P4cNvzlvI2bqqCuivskMqeUK9+2gcBGdT+Ya4ccIlMIeLiIrezrAaI7FBP++QKCp
	 DjQgRBjIynIH62zONs+krqgkKLkXAutbaCuoAUBsvLFXbysusI9XzCsCTTfBtDLcEqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOBw4LPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CA6606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOBw4LPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9BB11F000DB;
	Fri, 25 Dec 2026 18:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221618;
	bh=nbcJxGzO6xoYB917hncZJ8RyVIfG01upGh6afkNLXac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOBw4LPBpKdg3YshGxWm52XoKcgysWsoPQniMhZXgnVBvJUMA+RpZGOHO1gTyzonD
	 xQ8d7ne3N2twSOkEETf55dY9aeizyaYoXy+jSguLXtnI2+E/aOvoYmOKu0CuFGGxUS
	 g3k5gvlBfWuxO9qblyu+vtxpyiiOvQe3zjFHs3iGN9qN2b1HOzrMw/P/uNGk+AVYgD
	 a4WyQtjt52Zs1w4+0yApA2kFVK7tW5Fgbz76haktA1e5oxtw0AxbmxBcHLjlti7lhE
	 zkJEhhXdz14Em9TFnXfXXDuP5PDvr2hStRCUD5WzfJF6niBjzml/SWuZ7kT31anZhE
	 nCo+Knn1/YmhQ==
Message-ID: <sashiko-outbox-288383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 6/9] dm btree: add dm_btree_find_next_absent()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <c4f304160af5abde15e15b9fa3d76340da8c0e57.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <c4f304160af5abde15e15b9fa3d76340da8c0e57.1798220518.git.lars.ellenberg@linbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 18:00:17 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] dm btree: dm_btree_find_next_absent() can exceed dm-bufio
  lock limit
- [Medium] dm btree: unbounded stack recursion in
  find_next_absent_single()
- [Medium] dm btree: missing cond_resched() in find_next_absent_single()
  loop
- [Low] dm btree: find_next_absent_single() leaf scan ignores end and
  wraps U64_MAX
- [Low] dm btree: unnecessary child 0 descent in
  find_next_absent_single()
- [Low] dm btree: dm_btree_find_next_absent() retains top-level ro_spine
  locks
--

commit 41b9a9566d7bb53961e983e1d25b374d388a5bc6
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

dm btree: add dm_btree_find_next_absent()

This commit adds dm_btree_find_next_absent() and its helper
find_next_absent_single() to locate the first unmapped bottom-level key
at or after a starting key, bounded by an end key.

> diff --git a/drivers/md/persistent-data/dm-btree.c b/drivers/md/persisten=
t-data/dm-btree.c
> index abfbbab8c7c6b..e160707f4d26b 100644
> --- a/drivers/md/persistent-data/dm-btree.c
> +++ b/drivers/md/persistent-data/dm-btree.c
> @@ -498,6 +498,76 @@ int dm_btree_lookup_next(struct dm_btree_info *info,=
 dm_block_t root,
>  }
>  EXPORT_SYMBOL_GPL(dm_btree_lookup_next);
> =20
> +static int find_next_absent_single(struct dm_btree_info *info, dm_block_=
t root,
> +				   uint64_t key, uint64_t end, uint64_t *rkey)
> +{
> +	struct dm_block *node;
> +	struct btree_node *n;
> +	uint32_t nr_entries;
> +	int r, i;
> +
> +	r =3D bn_read_lock(info, root, &node);
> +	if (r)
> +		return r;
> +
> +	n =3D dm_block_data(node);
> +	nr_entries =3D le32_to_cpu(n->header.nr_entries);
> +	i =3D lower_bound(n, key);
> +
> +	if (le32_to_cpu(n->header.flags) & INTERNAL_NODE) {
> +		/* keys[i] is at most the lowest key in child i */
> +		for (i =3D max(i, 0); i < nr_entries; i++) {

[Severity: Low]
Does clamping i =3D max(i, 0) cause unnecessary descent down the leftmost
spine when key is below keys[0]?

Because keys[0] is at most the lowest key in child 0, lower_bound() < 0
already proves key is absent from the subtree.  Descending into child 0
adds extra bn_read_lock() calls and possible disk reads at every level
only to return key unchanged; guarding the loop with i >=3D 0 avoids this.

> +			r =3D find_next_absent_single(info, value64(n, i), key,
> +						    end, &key);

[Severity: Medium]
Can this recursive call overflow the kernel stack on corrupted metadata?

node_check() only validates per-block fields and cannot detect cycles or
bound tree depth, and bl_down_read() cycle detection is compiled out when
CONFIG_DM_DEBUG_BLOCK_MANAGER_LOCKING is disabled.  A cyclic or overly
deep INTERNAL_NODE chain will recurse until the kernel stack overflows.

Existing traversals such as dm_btree_del() and dm_btree_cursor cap depth
or use an explicit stack to avoid unbounded recursion.

> +			if (r || key >=3D end || i + 1 =3D=3D nr_entries ||
> +			    key < le64_to_cpu(n->keys[i + 1]))
> +				break;
> +		}

[Severity: Medium]
Should this loop call cond_resched() between child subtrees?

When metadata blocks are already cached in dm-bufio, bn_read_lock() and
dm_tm_unlock() complete without sleeping, and might_resched() is a no-op
under CONFIG_PREEMPT_NONE.  A SEEK_HOLE scan over a large warm-cached
mapped range can hog the CPU and trigger scheduling stalls or soft lockups.

> +	} else if (i >=3D 0 && le64_to_cpu(n->keys[i]) =3D=3D key) {
> +		while (i + 1 < nr_entries &&
> +		       le64_to_cpu(n->keys[i + 1]) =3D=3D key + 1) {
> +			i++;
> +			key++;
> +		}
> +		key++;
> +	}

[Severity: Low]
Can the leaf scan overshoot end and wrap on U64_MAX?

The dm-btree.h comment states traversal stops at end, so *rkey may be end
even if present.  Because this loop never checks key < end, an end inside
a contiguous run scans to the end of the leaf and returns a key > end that
may be present in the next leaf.

If a contiguous run reaches U64_MAX, key + 1 and the final key++ also wrap
key to 0.  Checking key >=3D end before descending and bounding the leaf
loop with key < end fixes both.

[ ... ]

> +		root =3D le64_to_cpu(internal_value_le);
> +	}
> +
> +	r =3D find_next_absent_single(info, root, keys[level], end, rkey);
> +out:
> +	exit_ro_spine(&spine);
> +	return r;
> +}

[Severity: Medium]
Can keeping spine locked across find_next_absent_single() exceed
dm-bufio's per-thread buffer limit and self-deadlock?

The upper-level loop holds up to 2 read-locked buffers in spine, and
find_next_absent_single() holds one bn_read_lock() per level of the bottom
tree at once.  On dm-thin, THIN_MAX_CONCURRENT_LOCKS is 6, so an outer
tree of height >=3D 2 with a height-5 bottom tree holds 7 buffers.

Under memory pressure, __alloc_buffer_wait_no_callback() exhausts
reserved_buffers and hangs in __wait_for_free_buffer() waiting on this
same thread while holding pmd->root_lock.  Calling exit_ro_spine(&spine)
before find_next_absent_single() frees those 2 buffers immediately.

[Severity: Low]
Does retaining spine across find_next_absent_single() also cause reader
contention on shared top-level pool blocks under
CONFIG_DM_DEBUG_BLOCK_MANAGER_LOCKING?

Under that config, struct block_lock caps concurrent readers at
MAX_HOLDERS (4), so four concurrent readers on unrelated thin volumes in
the same pool stall other readers in bl_down_read() for the whole bottom
scan.  Calling exit_ro_spine(&spine) earlier avoids pinning those blocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D6
