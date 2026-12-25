Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221723;
	b=5Z+aUTiM86oyOs+1Tv8kKYWfpre2LIlejVn6iMj0MVmBgTtf+d1807QzNSd6nJ6X0CFt
	 TLrF05k4jjHkAeuH8uAqZlA9ut7vWjenkoKp4cVK2WMM41JKtCIwoufSB6YP5HLf7lmZn
	 zgEHJcJviV/2EejRd99P4fpGpZW6Qk73j0BSqJYOgMsA7feb/MYF2s2+T0JPr21+xPegx
	 sCCcBzZsRIldiD3I0jS82oEW+RTmdOr/oVVBttt4Bz9riHAVJs6Arz9KDCKcjZwlXEhWQ
	 qzBwshAkM2kYu58kV6F1uvgSDKbzLLQognWrr1WmpcyG9dTzJ89V0lVn2jiS7nHVzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221723;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HNEKUYxPaM6kulnHs6qYk9ZQE4oiSHNBBDWk/9yfc7s=;
	b=dvUVGbV+dSzMGqC2iV+i1kHlgLGdsQqPWZFOID8pXYu1xCrYzY1VTp74XQCL8guTTO+h
	 raNOjNAP9qcf2WpX4Ab9nud78n+nxQ0ZuFM0jJXXi3SW8zBPdm03tW+SkrxEsOVVwVh4O
	 t4QC65a36r2tQRjKD91cvIgWDYrylftrcWQIy6Qz7YHn6uKwjr1VrPwfO3OcmbAdpB7Xa
	 J/PjhICiBHgcz+pRcsTfL5sfyN4WnghTrgaiXBbrk/nLWVqUjBgNtvYH883vi8m8FCdCu
	 wtCtMxsT0VlX14gmv7UbSs3PSYlL2Ccf6cVgTNFjAZFP3vi2YIp9Oapkk3tumvuP04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gLXeGpY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3E2606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 18:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLXeGpY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972501F000D9;
	Fri, 25 Dec 2026 18:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221723;
	bh=HNEKUYxPaM6kulnHs6qYk9ZQE4oiSHNBBDWk/9yfc7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gLXeGpY/3LSsuJcGuWE5MU0Am3KRv4rou5/91XkyadzPEPZkzH3NBNUPy/HJHv8BO
	 uh+GFdVykX8muxkXerir3G7ZVDy9z96U4zKWpyZ8rG5T5/eHk9/0fcPgnJoKkOUtk7
	 7CdYiuCUQkvAvi2Mf0v3LhTODOToNSKxogJjgrtj2B3nyCrmsWx7s+K4SmA9T7DXjY
	 H2XS0UpXixsgUlb5AZsr9VS5jCyGtmz0nQYoBQjQESQ6PnFHheMpwGLN+h0Jzc9WeD
	 I4Invb210cM5ibtAVM3G9apqlfVeDSzUCLb4WTi7CiSYsKIQdqHs2HDMJ+N7kpp3RD
	 eXMU0snwX2OnA==
Message-ID: <sashiko-outbox-288386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 7/9] dm thin: report unmapped blocks with SEEK_DATA
 and SEEK_HOLE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <fee4b95b0082e3eba5b67545d0ac70c958bccec5.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <fee4b95b0082e3eba5b67545d0ac70c958bccec5.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 18:02:02 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] dm thin: thin_seek_hole_data() issues metadata I/O while
  suspended
- [Medium] dm thin: uninitialized and racy tc->origin_size read in
  thin_origin_seek()
- [Medium] dm thin: unbounded next * block_bytes overflow and SEEK_HOLE
  loop
- [Medium] dm thin: seek lookups exceed THIN_MAX_CONCURRENT_LOCKS bufio
  limit
- [Medium] dm thin: thin_origin_seek() mismatches read-only/OOS origin
  reads
- [Medium] dm thin: thin_seek_hole_data() queries origin when mapped =3D=3D
  offset
- [Medium] dm: unbounded stack recursion across stacked DM devices in
  seek_hole_data
- [Medium] dm thin: thin_seek_hole_data() discards origin offset causing
  O(N^2) rescans
- [Medium] dm thin: thin_next_unmapped() stalls root_lock across
  65536-block btree walk
- [Medium] dm btree: unbounded stack recursion in
  find_next_absent_single()
- [Low] dm thin: redundant btree and origin seeks in
  thin_seek_hole_data()
--

commit d5895dfb61ce29253217aa7dfd4a4583d1c1bbf2
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

dm thin: report unmapped blocks with SEEK_DATA and SEEK_HOLE

This commit implements ->seek_hole_data() for the dm-thin target so that
unmapped blocks are reported as holes and mapped blocks as data, forwarding
unmapped ranges below origin_size to the external origin when present.

> diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
> index 8fca13dcbe538..f97ad0446cad8 100644
> --- a/drivers/md/dm-thin-metadata.c
> +++ b/drivers/md/dm-thin-metadata.c
> @@ -1638,6 +1638,40 @@ int dm_thin_find_mapped_range(struct dm_thin_devic=
e *td,
>  	return r;
>  }

[ ... ]

> +int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
> +				     dm_block_t begin, dm_block_t end,
> +				     dm_block_t *result)
> +{
> +	int r =3D -EINVAL;
> +	struct dm_pool_metadata *pmd =3D td->pmd;
> +	dm_block_t keys[2] =3D { td->id, begin };
> +
> +	down_read(&pmd->root_lock);
> +	if (!pmd->fail_io)
> +		r =3D dm_btree_find_next_absent(&pmd->info, pmd->root, keys,
> +					      end, result);
> +	up_read(&pmd->root_lock);

[Severity: Medium]
Can dm_btree_find_next_absent() exceed THIN_MAX_CONCURRENT_LOCKS (6)?

dm_btree_find_next_absent() keeps up to 2 top-level device-tree buffers
locked in its ro_spine while find_next_absent_single() recursively locks
every level of the bottom-level mapping btree.  On a large pool with more
than 252 thin devices and a 5-level mapping btree, that holds 7 buffers at
once; under memory pressure when no unclaimed dm_bufio buffer is available,
the 7th request self-deadlocks in __wait_for_free_buffer() while holding
pmd->root_lock and thin_md->io_barrier SRCU.

dm_btree_lookup_next() via dm_thin_find_next_mapped_block() has the same
pattern.  Calling exit_ro_spine(&spine) after copying the bottom-level root
keeps the lock count within THIN_MAX_CONCURRENT_LOCKS.

[Severity: Medium]
Can find_next_absent_single() overflow the kernel stack on corrupted
metadata?

dm_thin_find_next_unmapped_block() is the first caller of
dm_btree_find_next_absent(), whose helper find_next_absent_single()
recurses on INTERNAL_NODE blocks without a depth limit (as does
dm_btree_lookup_next_single() via dm_thin_find_next_mapped_block()).  With
CONFIG_DM_DEBUG_BLOCK_MANAGER_LOCKING disabled, re-locking an already
cached block succeeds, so a cyclic or deep INTERNAL_NODE chain recurses
until kernel stack overflow.

> diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
> index e695fc356c4dc..8c98f8f242ca5 100644
> --- a/drivers/md/dm-thin.c
> +++ b/drivers/md/dm-thin.c
> @@ -4468,6 +4468,93 @@ static void thin_status(struct dm_target *ti, stat=
us_type_t type,
>  	DMEMIT("Error");
>  }
> =20
> +/* Unmapped blocks below origin_size read from the external origin. */
> +static loff_t thin_origin_seek(struct thin_c *tc, loff_t pos, int whence)
> +{
> +	loff_t origin_end =3D (loff_t)tc->origin_size << SECTOR_SHIFT;
> +	loff_t ret;
> +
> +	if (!tc->origin_dev || pos >=3D origin_end)
> +		return whence =3D=3D SEEK_DATA ? LLONG_MAX : pos;

[Severity: Medium]
Can thin_origin_seek() observe tc->origin_size as 0 before thin_preresume()
runs?

thin_ctr() leaves tc->origin_size zeroed until thin_preresume() sets it,
but do_resume() publishes the live table before calling dm_resume():

CPU0                                CPU1
do_resume()
  dm_swap_table()
    __bind()
      rcu_assign_pointer(md->map, t)
                                    dm_blk_seek_hole_data()
                                      dm_get_live_table()
                                      thin_seek_hole_data()
                                        thin_origin_seek()
                                          origin_end =3D 0  <-- origin is h=
ole
  dm_resume()
    thin_preresume()
      tc->origin_size =3D ...

Because dm_blk_seek_hole_data() does not wait for resume, a seek in this
window reports the entire external origin as a hole, causing copy tools to
skip real origin data.

There is also an unsynchronized plain store in thin_preresume() racing with
the plain 64-bit load here, which can tear on 32-bit architectures during
resume after an origin resize.  Initializing tc->origin_size in thin_ctr()
and synchronizing updates resolves both.

[Severity: Medium]
Does clamping at origin_end match read behavior in PM_READ_ONLY,
PM_OUT_OF_METADATA_SPACE, and PM_OUT_OF_DATA_SPACE modes?

In those three modes, __process_bio_read_only() remaps all unmapped reads
to origin_dev without checking tc->origin_size.  Unmapped reads at or past
origin_end therefore fail with I/O errors (if the thin device is larger
than origin_dev) or return non-zero data (if origin_dev grew since
thin_preresume()), so reporting them as holes violates the SEEK_HOLE
contract.

> +
> +	ret =3D dm_bdev_seek_hole_data(tc->origin_dev->bdev, pos, whence);

[Severity: Medium]
Is there any recursion depth limit when dm-thin targets are stacked via
external origins?

Unlike normal I/O flattened by current->bio_list, dm_blk_seek_hole_data()
-> thin_seek_hole_data() -> thin_origin_seek() -> dm_bdev_seek_hole_data()
-> bdev_seek_hole_data() recurses synchronously on the kernel stack.
Because dm_get_device() and bd_link_disk_holder() only reject direct
self-reference, reloading two thin devices into a mutual external-origin
cycle or deep stack overflows the kernel stack on lseek().

[ ... ]

> +/* Bounds the time that one metadata walk holds the root lock. */
> +#define SEEK_WINDOW_BLOCKS (1 << 16)
> +
> +static int thin_next_unmapped(struct thin_c *tc, dm_block_t block,
> +			      dm_block_t nr_blocks, dm_block_t *result)
> +{
> +	dm_block_t end;
> +	int r;
> +
> +	do {
> +		if (fatal_signal_pending(current))
> +			return -EINTR;
> +		end =3D min(nr_blocks, block + SEEK_WINDOW_BLOCKS);
> +		r =3D dm_thin_find_next_unmapped_block(tc->td, block, end, result);
> +		block =3D end;
> +	} while (!r && *result =3D=3D end && end < nr_blocks);
> +
> +	return r;
> +}

[Severity: Medium]
Is 65536 blocks too large a window to hold pmd->root_lock?

At 84 to 252 entries per 4 KiB btree leaf, one window reads 260 to 780 leaf
blocks synchronously at queue depth 1 with no prefetching while holding
pool-wide pmd->root_lock.  Because rw_semaphore is writer-fair, as soon as
any pool metadata write waits on down_write(&pmd->root_lock), per-BIO
dm_thin_find_block() lookups across all sibling thin volumes stall until
the entire 65536-block scan finishes.

> +
> +static loff_t thin_seek_hole_data(struct dm_target *ti, loff_t offset,
> +				  int whence)
> +{
> +	struct thin_c *tc =3D ti->private;
> +	uint32_t spb =3D tc->pool->sectors_per_block;
> +	loff_t block_bytes =3D (loff_t)spb << SECTOR_SHIFT;
> +	dm_block_t nr_blocks =3D div_u64(ti->len + spb - 1, spb);
> +	dm_block_t block, next;
> +	loff_t ret, mapped;
> +	int r;
> +
> +	if (get_pool_mode(tc->pool) =3D=3D PM_FAIL)
> +		return -EIO;

[Severity: High]
Can thin_seek_hole_data() submit metadata I/O while the thin device and
thin-pool are suspended?

Neither dm_blk_seek_hole_data() nor thin_seek_hole_data() checks suspend
state before walking metadata:

CPU0                                CPU1
pool_presuspend()
  pool->suspended =3D true
  pool_suspend_active_thins()
    dm_internal_suspend_noflush()
  (metadata LV _tmeta suspended)
                                    dm_blk_seek_hole_data()
                                      dm_get_live_table()  [SRCU]
                                      thin_seek_hole_data()
                                        down_read(&pmd->root_lock)
                                        dm_bufio_read()
                                          wait_on_bit_io() <-- hangs forever

When pool->md_dev is also suspended (such as an LVM _tmeta device during
pool maintenance), a cache miss in dm_bufio_read() sleeps in
TASK_UNINTERRUPTIBLE while holding thin_md->io_barrier SRCU and
pmd->root_lock, deadlocking subsequent suspend, table swap, or teardown on
thin_md as well as metadata writers.

> +
> +	/* Each pass looks at one unmapped range and the mapped block after it.=
 */
> +	for (;;) {
> +		block =3D div_u64(offset >> SECTOR_SHIFT, spb);
> +		if (whence =3D=3D SEEK_HOLE) {
> +			r =3D thin_next_unmapped(tc, block, nr_blocks, &block);
> +			if (r)
> +				goto fail;
> +			if (block >=3D nr_blocks)
> +				return LLONG_MAX;
> +			offset =3D max_t(loff_t, offset, block * block_bytes);
> +		}
> +
> +		r =3D dm_thin_find_next_mapped_block(tc->td, block, &next);
> +		if (r =3D=3D -ENODATA)
> +			mapped =3D LLONG_MAX;
> +		else if (r)
> +			goto fail;
> +		else
> +			mapped =3D max_t(loff_t, offset, next * block_bytes);

[Severity: Medium]
Can next * block_bytes overflow signed loff_t and put SEEK_HOLE into an
infinite loop?

dm_thin_find_next_mapped_block() returns a raw 64-bit btree key with no
upper bound.  If corrupted metadata has a key large enough that
next * block_bytes wraps so mapped =3D=3D offset, SEEK_HOLE fails ret < map=
ped,
sets offset =3D mapped without advancing, and spins forever while holding
md->io_barrier SRCU (and SEEK_DATA returns the wrapped offset).

Even without overflow, on a shrunk thin device with a mapping at
next >=3D nr_blocks and an origin past ti->len, SEEK_HOLE advances offset
past ti->len and passes begin > end to dm_thin_find_next_unmapped_block().
Treating next >=3D nr_blocks the same as -ENODATA prevents both.

[Severity: Low]
Is dm_thin_find_next_mapped_block() needed on SEEK_HOLE when there is no
external origin covering offset?

When !tc->origin_dev or offset >=3D origin_end, thin_origin_seek() always
returns offset, so the second root_lock acquisition and btree lookup
(which can read cold sibling leaves from disk) is discarded immediately.

> +
> +		ret =3D thin_origin_seek(tc, offset, whence);
> +		if (ret < 0 || ret < mapped)
> +			return ret;
> +		if (whence =3D=3D SEEK_DATA)
> +			return mapped;

[Severity: Medium]
Should thin_origin_seek() be skipped when mapped =3D=3D offset?

When the block at offset is already mapped in the thin device, [offset,
mapped) is empty and reads at offset never touch origin_dev.  Calling
thin_origin_seek() anyway performs a wasted origin scan whose non-negative
result can never be less than mapped, and propagates negative errors such
as -EIO from a failed origin to fail a seek on an already-mapped block.

> +
> +		offset =3D mapped;

[Severity: Medium]
Should SEEK_HOLE advance offset to ret instead of mapped here?

When ret >=3D mapped, thin_origin_seek() has already shown that [offset, re=
t)
contains no holes in origin_dev.  Setting offset =3D mapped discards that
progress and re-walks every thin transition and origin range across
[mapped, ret), turning SEEK_HOLE into O(N^2) work on a sparse external
origin while pinning md->io_barrier SRCU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D7
