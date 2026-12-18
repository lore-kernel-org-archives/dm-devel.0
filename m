Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577847;
	b=BSmNpQcedWNudXjoZXJNx2tjQNaYxhXFB/vchSP2ZRrQ3eJMePDLqZEKhYU9A2UkeG0t
	 17G9a6m7Hofz1tOC6AyiGDXF8crXqqy2ljw9HU0xjD3E1clF2Pna8sgRVY4LLOJA7rRhb
	 pwSzSMU//74Pq9GW36zE4qfcRDChBjk78jSV4Vtdw1resTFK7OZ5RGmdG/54b5GpTIu7n
	 t2x+fo1vAK5q7SOv4YlrB6zWebT5I385yqbeOlI4iHTzwlCy8KLSO+O4o7J56z8i9N7Q7
	 R7GnQ9rp2HV5tjKeIGGftVopuYiz/cblq0C7pBGKnw+F2LW9nIn++QizVnLlJLXb0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yGLA5GG04VTKbCmpK+ozTdToNjF2IKn9yUTZSSZi5KU=;
	b=WyWpZnf5+yP9gVeEon/X+4nSZE/ouZ4FeX9O+FAQilK37gAeJN//WG3YleLExczZDvXw
	 14t4RcXnLfr9GLoFxQSBre7lNybO1CTE05JK5QHWZKhmTvBpqucm5ARv5mWH5aYEqu1FT
	 p3GhucWZGrDWTA0oeoCkmEbYVA59FFW+EiPONXbjyknjzcnrD15vU3n2/W7gyaOt4M/Sl
	 pchsipua85BETLcins0/jVD7+CDBiIBAJmDsl0BszDQfL8TBVnMjhrFZnei8emtAVSnJv
	 Wcki8DSCMgw8sIwYsf3p4Knj5wpMMFEgQGBOqTeke9PDhjO4+tRxhNDTvqXsMPH5LxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzktogOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FAF606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzktogOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53FE21F000D9;
	Fri, 18 Dec 2026 07:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577847;
	bh=yGLA5GG04VTKbCmpK+ozTdToNjF2IKn9yUTZSSZi5KU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QzktogOtpR62RERc48aumnltV6rxgx7DlgtnSGp9fk0LgbF+c/WtadnCGpY8CKo5f
	 qJqGE/mTNVsc9FKrTwTFyhWyKWc1OjkkWnnDNd4eSnljUpsN+tsKG02jTR+KELC+/n
	 jJHDqfXNzC/vFAmGfH6Rp6Keig3GVVwRemjsc7wNeFky2wlzedEKGv4mDXB+BaHg6z
	 y4Y+m7l42t/nrZwhHgQeUvaBlrssxENVsvGT2QQm8H5x/k5snOtHByGUv1i/uSg81O
	 KLKj7f5ebbDB9smhQX3GXe7KPuPeR+nfzDAWoyMJoojvOCqeWoQwICa5c+0YODOH7Y
	 ZaWdaec6oXuIA==
Message-ID: <sashiko-outbox-276878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-pcache: validate target length and subtree count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bilal Hashim" <AeeSec@126.com>, "Dongsheng Yang" <dongsheng.yang@linux.dev>, "Zheng
 Gu" <cengku@gmail.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <179757704480.21560.2185390706608628749@126.com>
References: <179757704480.21560.2185390706608628749@126.com>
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
Date: Fri, 18 Dec 2026 07:10:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dm-pcache: missing Fixes trailer for introducing commit
  1d57628ff95b
--

commit 233021cf94d769a68cc2fd9019f564c0c20f1a8e
Author: Bilal Hashim <AeeSec@126.com>

> dm-pcache: validate target length and subtree count
>
> In dm_pcache_ctr(), the DM target length ti->len is never validated
> against the backing device size backing_dev->dev_size, while
> cache->req_key_tree.subtrees[] is sized from backing_dev->dev_size in
> cache_init_req_keys(). If a DM table is loaded with ti->len larger than
> backing_dev->dev_size (and n_subtrees > 1), any bio targeting sectors
> beyond backing_dev->dev_size indexes past the end of subtrees[] in
> get_subtree(), causing a slab-out-of-bounds read/write when acquiring
> cache_subtree->tree_lock and modifying the RB-tree.
>
> In addition, cache_init_req_keys() computes n_subtrees via
> DIV_ROUND_UP(cache->dev_size << SECTOR_SHIFT, PCACHE_CACHE_SUBTREE_SIZE)
> and stores the result in a u32, which can overflow the shift or truncate
> n_subtrees to a small value (or zero) for very large backing devices.
>
> Fix both issues by:
> 1. Rejecting empty backing devices or tables with ti->len >
>    backing_dev->dev_size in backing_dev_start() before allocating
>    backing device mempools.
> 2. Computing n_subtrees in sectors using DIV_ROUND_UP_ULL() in a u64
>    and returning -EINVAL if it is zero or exceeds U32_MAX.
>
> Tested in QEMU (x86_64, KASAN) with a 512 MiB pmem cache device and an
> 8 MiB ramdisk backing device: loading a 16 MiB pcache target and writing
> at 12 MiB reproduces a KASAN slab-out-of-bounds write in
> pcache_cache_handle_req() -> do_raw_spin_unlock() before this patch, and
> DM_TABLE_LOAD is cleanly rejected with -EINVAL after applying it.
>
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

[Severity: Low]
This fixes bugs in backing_dev_start() and cache_init_req_keys()
introduced with dm-pcache.  Should this include:

  Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-ma=
pper")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179757704480.21560.=
2185390706608628749@126.com?part=3D1
