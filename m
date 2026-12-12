Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070416;
	b=lFUHq+ivS90Z9XqXCU9UKsoTAjIK8te/nj0dC1XyyYKt+Ide1w4EYLBH+5tzYSuX9Omc
	 Ab458IfxYgYZCFPG/q4xDB+ZUPuAgc1yeb6o62JsoT9nGQZX72zyNH48HlfxKITGpfYbj
	 Zm3T3cR4SzZQyQ39rPYMtVgQcGdCPuD9EY7LolNpbBbD1uLzwPoSo2HzUkvxMN1y9jyW9
	 iCaNU+9bwSzxRzcycLvy0DP0/0qHlNdS3lcp3lMu2BQNV4jgteWeHkX2rTGuowqDkh25l
	 21R2Pc4AR5vNuMbdciNaSq9zFin8k/5Sje1cNM5SNITXp70DGLl7/7rwIgwbbYcoxhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IhuyjPFCbuvq/xtmTBjAynej387lU4bzRDb4UIrvMGE=;
	b=KZyzFDe8NsdhfHSj0VeeOy7Okg+DrT8W6WjajU1dJJ0f26e+1MTYF3yMgXtSNb4xr6+4
	 OK693hEo0ryFCL+TKBa42vNrCu1TV9TRVqhQAi7U6k5BMRLCrXNF+1B7XE0ENlv2/Afm4
	 WDZujW/6ICQCwzhrYe7uPstenz83Pzfs2GT6Ge05KOJ9owi81mDhsjMXxxMFL7IY9R+An
	 9JwF9Xuwy0fxMcO/ZbYvtFjftjSb8HVBiROth5qJaBpsSgczaTgzVyTpG3pDtxYzkeKuA
	 ppvTcT1Tu1/jNotVPqvBHa/qUcuI7a1JPfsSRttr/scOt/tIaWCXtUd+9KzaxtLa79Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Czudlwgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A686606A31A
	for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 10:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Czudlwgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593861F00936;
	Sat, 12 Dec 2026 10:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070415;
	bh=IhuyjPFCbuvq/xtmTBjAynej387lU4bzRDb4UIrvMGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CzudlwgsiOx5dXsDNLR9RPPg26k/M4s3F20aKcCjck489aQA8uRXoc/Czg/eDeUxo
	 2IqXLVnENYuHXWqM3LDo5wrtVHE+fqBdkMVsroEf2AwgjHZgnIFkURp5TBDqqyWoYE
	 R0m3XjGGMN4RAeIB+ftjHXRl9RfSXGU6/cZN5Geb4dZ42GkkWYn5BQ2Cr8JkHhoPbB
	 dxVKtTVw+B4AqZLYlu2abX1xGTIqGoS+79zKZwXQYz3q0n2fgzBVEYpo57cDXMc09z
	 Y4cewCZouBgLDkcusDB5z9Du5kKPKoh2sBoG3rEltWbfSKNt9DevDi1WYw84wC0g6x
	 V8WcVNNCYIo3w==
Message-ID: <sashiko-outbox-265370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm cache: fix discard limits on large origins
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anh Nguyen Hoang" <anhnh.4work@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: "Joe Thornber" <ejt@redhat.com>, dm-devel@lists.linux.dev
In-Reply-To: <20261212-kbug-l2324-v1-1-1ee8f0815474@gmail.com>
References: <20261212-kbug-l2324-v1-1-1ee8f0815474@gmail.com>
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
Date: Sat, 12 Dec 2026 10:13:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm cache: INT_MAX discard blocks cause O(N) suspend stalls
  and metadata ENOSPC
- [Medium] dm cache: missing cond_resched() in discard bitset loops
  risks soft lockup
--

commit e7389d1397889f03febd18a3ab8314f6aae81dd0
Author: Anh Nguyen Hoang <anhnh.4work@gmail.com>

dm cache: fix discard limits on large origins

This commit widens the discard_block_size * 1024 calculation in
set_discard_limits() to avoid 32-bit overflow and caps discard_block_size
below 4 GiB in calculate_discard_block_size().  In cache_create(), it
replaces the 32-bit discard block size check with an INT_MAX limit on the
number of discard blocks.

> diff --git a/drivers/md/dm-cache-target.c b/drivers/md/dm-cache-target.c
> index 969d60cf653eb..0cd572ae4ddc9 100644
> --- a/drivers/md/dm-cache-target.c
> +++ b/drivers/md/dm-cache-target.c

[ ... ]

> @@ -2393,7 +2394,8 @@ static sector_t calculate_discard_block_size(sector=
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

[ ... ]

> @@ -2524,8 +2526,8 @@ static int cache_create(struct cache_args *ca, stru=
ct cache **result)
>  	discard_block_size =3D
>  		calculate_discard_block_size(cache->sectors_per_block,
>  					     cache->origin_sectors);
> -	if (discard_block_size > U32_MAX) {
> -		*error =3D "Discard block size exceeds 32 bits";
> +	if (dm_sector_div_up(cache->origin_sectors, discard_block_size) > INT_M=
AX) {
> +		*error =3D "Too many discard blocks";
>  		r =3D -EOVERFLOW;
>  		goto bad;
>  	}

[Severity: Medium]
Can allowing up to INT_MAX discard blocks exhaust metadata space on
suspend and stall cache_postsuspend()?

Previously, discard_nr_blocks was bounded to at most 16,385 (~2 KiB in
memory and one 4 KiB metadata block on disk).  With discard_block_size
capped below 4 GiB, origins above 32 TiB can grow the discard bitset up
to ~257.5 MiB on disk even when discard passdown is enabled.

Neither cache_create() nor cache_preresume() checks metadata capacity
for the bitset.  Instead, cache_postsuspend() -> sync_metadata() ->
write_discard_bitset() calls dm_cache_discard_bitset_resize(), where
-ENOSPC triggers metadata_operation_failed() and aborts the transaction.

Even with enough metadata space, write_discard_bitset() persists each
bit with per-bit spin_lock_irq() and down_write() cycles plus B-tree
updates every 64 bits, stalling suspend while I/O is frozen.
cache_create() can also vzalloc() up to 256 MiB for discard_bitset.

[Severity: Medium]
Does raising discard_nr_blocks to INT_MAX expose soft lockups in the
discard bitset loops on CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY
kernels?

Several existing loops iterate up to discard_nr_blocks times without
calling cond_resched():

- cache_preresume() -> dm_cache_load_discards() -> __load_discards()
  holds READ_LOCK(cmd) across the full loop, and on unclean metadata
  open runs a pure CPU loop with no I/O or sleeping calls.
- set_discard_range(), also called from cache_preresume(), runs a tight
  loop of set_discard() calls over the expanded discard range.
- write_discard_bitset() loops up to discard_nr_blocks times during
  cache_postsuspend() with no cond_resched().

On very large origins this can trigger CPU soft lockup watchdogs and RCU
stalls while holding dm suspend locks or metadata rwsems.  Adding
cond_resched() (or keeping discard_nr_blocks tightly bounded) would
avoid the lockups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-kbug-l2324=
-v1-1-1ee8f0815474@gmail.com?part=3D1
