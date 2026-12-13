Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129910;
	b=bqgBgI0jDOWA9FQ1+d9Olr7XEPf7uqlyIIkrjKT0nhMWr6jDe6q2AcSo2N0hg05FkMQW
	 UuOFK3FkgHGaVRujPq58OGVxGudCbjKu12jgWiTVXOSVQSTgavfdES+HwmDAp2IW3IXA4
	 LfsYc8p8UTo3Fiq8YMk2JAwijEdUvtbvJG9Ds59tw4aZZ8YjqfRqQwc/qOAF8uLjDByzZ
	 ZKHwXMnaSz3qSSE70ErfST4TQio9QQi0Tnr0dD2/cvYPa3KBvkwcH9MGE4JHHDj7+TGxE
	 24MIUgkO9rFCOgEGKIXD2GyiufQOmOd47GjeQpGclj+Fnxuu/r9I8eMugeJSeDfQyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129910;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CJouWGdLWa8FJ5HJF+NLlK6Kmsw1v+plMtPQKbKumlU=;
	b=T6h8g9wH2OHMCWCyrsMbKa2x+tzpoGFXV+Ab5Ary0eepEEq3ILha3Lkxfes00by/hNcQ
	 CRkuc4DUvvROIsAtoirRyYFC3uhcKEjyRb9egC5PKNDmjgw2ub7zq0zvzmy4UouNJn8qY
	 ZGWYTWP7bUmf1JwgYfKpDUnCaIa9oD8Zg1beTC7gSbmYHJpD8/fRW2M6w/0avkdYFFM2r
	 qxQOFA69a+rfSm9WrB6CD/fqfMysxPsZTK+RhN5cCnjN/6x1oHRk9bOU/qvMWDVw35eg7
	 B+cfwS6wWE8ohw3GMF7U6vxePVE5b8zPaeFt9Ge47zOni9zSwNryTcKgY6+Wp8Yhm6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKbFowzo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD54606A327
	for <dm-devel@lists.linux.dev>; Sun, 13 Dec 2026 02:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKbFowzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9C141F00936;
	Sun, 13 Dec 2026 02:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129910;
	bh=CJouWGdLWa8FJ5HJF+NLlK6Kmsw1v+plMtPQKbKumlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gKbFowzoWBnx33Oo6Qg8grS+WKh81vGd5tfGvcHrvQHqqEjWrTSJj9kMknrsps18Q
	 xaI27+Tu+arkNhOReoSn9qjWPIx/Ixz3KVo9/bL1WmdBypuQTt+YXKeLtnyeGXwSsw
	 wcvc3BJqxIv27DwDdQOzMyV8r39AUgsmzhhsRq7QDN7jH6bNXTcy0bpbVIpfnzlccl
	 mdZk+8OqaeR5tE8AC3Gt+iQvjpf5ua/Z6eA/jeKEgW97ytoqQe3dHuAwQleBdFbobr
	 3smC/N/ZN+0otvvaLBT+Oo7W4Ra9iDOvE583RJBENGiDw1rK2HlflegEUbDnqPE9KP
	 CokTbhBzoO6fg==
Message-ID: <sashiko-outbox-266237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dm cache: fix discard limits on large origins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anh Nguyen Hoang" <anhnh.4work@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: "Joe Thornber" <ejt@redhat.com>, dm-devel@lists.linux.dev
In-Reply-To: <20261213-kbug-l2324-v2-1-242c2468865b@gmail.com>
References: <20261213-kbug-l2324-v2-1-242c2468865b@gmail.com>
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
Date: Sun, 13 Dec 2026 02:45:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm cache: calculate_discard_block_size() > 2 GiB breaks
  non-pow2 discards
- [Medium] dm cache: 2^24 discard blocks stall suspend/resume loops and
  grow metadata
--

commit 0b8c2e3ad406b9a1b8906f9f3daf9ad5db43245d
Author: Anh Nguyen Hoang <anhnh.4work@gmail.com>

dm cache: fix discard limits on large origins

This commit caps discard_block_size below 4 GiB, replaces the 32-bit
discard_block_size check with a 2^24 discard block count limit, and
widens the max_hw_discard_sectors calculation in set_discard_limits() to
avoid 32-bit overflow.

> diff --git a/drivers/md/dm-cache-target.c b/drivers/md/dm-cache-target.c
> index 969d60cf653eb..fedcb9344c91c 100644
> --- a/drivers/md/dm-cache-target.c
> +++ b/drivers/md/dm-cache-target.c
> @@ -2377,9 +2377,12 @@ static int create_cache_policy(struct cache *cache=
, struct cache_args *ca,
> =20
>  /*
>   * We want the discard block size to be at least the size of the cache
> - * block size and have no more than 2^14 discard blocks across the origi=
n.
> + * block size and have no more than 2^14 discard blocks across the origi=
n,
> + * unless that needs a discard block too big for the discard granularity.
> + * Then there are more, but never more than 2^24.
>   */
>  #define MAX_DISCARD_BLOCKS (1 << 14)
> +#define DISCARD_BLOCKS_LIMIT (1 << 24)
> =20
>  static bool too_many_discard_blocks(sector_t discard_block_size,
>  				    sector_t origin_size)
> @@ -2393,7 +2396,8 @@ static sector_t calculate_discard_block_size(sector=
_t cache_block_size,
>  	sector_t discard_block_size =3D cache_block_size;
> =20
>  	if (origin_size)
> -		while (too_many_discard_blocks(discard_block_size, origin_size))
> +		while (too_many_discard_blocks(discard_block_size, origin_size) &&
> +		       discard_block_size * 2 <=3D UINT_MAX >> SECTOR_SHIFT)
>  			discard_block_size *=3D 2;
> =20
>  	return discard_block_size;

[Severity: Medium]
Can this cap break discards for non-power-of-two cache block sizes when
no_discard_passdown is set?

parse_block_size() allows any multiple of 32 KiB, so repeated doubling
for a 96 KiB cache block on an origin over 24 TiB stops at 3 GiB.
set_discard_limits() exposes that value as limits->discard_granularity,
and bio_discard_limit() uses power-of-two bitmasks:

block/blk-lib.c:bio_discard_limit() {
	...
	return round_down(BIO_MAX_SIZE, discard_granularity) >> SECTOR_SHIFT;
}

For any discard_granularity in (2 GiB, 4 GiB), round_down() clears bit
31 and returns a bio smaller than discard_block_size (1 GiB for 3 GiB),
and the alignment branch is also smaller.  calc_discard_block_range()
then drops every bio, so blkdiscard succeeds without marking any blocks.

Capping discard_block_size at SZ_2G >> SECTOR_SHIFT avoids this range.

[ ... ]

> @@ -2524,14 +2529,14 @@ static int cache_create(struct cache_args *ca, st=
ruct cache **result)
>  	discard_block_size =3D
>  		calculate_discard_block_size(cache->sectors_per_block,
>  					     cache->origin_sectors);
> -	if (discard_block_size > U32_MAX) {
> -		*error =3D "Discard block size exceeds 32 bits";
> +	discard_nr_blocks =3D dm_sector_div_up(cache->origin_sectors, discard_b=
lock_size);
> +	if (discard_nr_blocks > DISCARD_BLOCKS_LIMIT) {
> +		*error =3D "Too many discard blocks";
>  		r =3D -EOVERFLOW;
>  		goto bad;
>  	}
>  	cache->discard_block_size =3D discard_block_size;
> -	cache->discard_nr_blocks =3D to_dblock(dm_sector_div_up(cache->origin_s=
ectors,
> -							      cache->discard_block_size));
> +	cache->discard_nr_blocks =3D to_dblock(discard_nr_blocks);
>  	cache->discard_bitset =3D alloc_bitset(from_dblock(cache->discard_nr_bl=
ocks));
>  	if (!cache->discard_bitset) {
>  		*error =3D "could not allocate discard bitset";

[Severity: Medium]
Can allowing up to 2^24 discard blocks stall suspend and resume or
exhaust metadata space on origins over 32 TiB?

write_discard_bitset() during cache_postsuspend(), and
set_discard_range() and __load_discards() during cache_preresume(), now
loop up to 2^24 times without cond_resched().  This can trigger soft
lockups and RCU stalls on non-preemptible or voluntary-preempt kernels.

write_discard_bitset() also locks cache->lock and cmd->root_lock per bit
instead of rewriting the bitset in bulk with dm_bitset_new() like
__set_dirty_bits_v2().

Finally, the on-disk bitset grows from 1 to up to 516 4 KiB blocks
(about 4 MiB during CoW resize), so upgrading a large table with a
tightly sized metadata device can fail dm_cache_discard_bitset_resize()
with -ENOSPC on suspend and force the cache read-only or into fail mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-kbug-l2324=
-v2-1-242c2468865b@gmail.com?part=3D1
