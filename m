Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577869;
	b=vG4Y+qGWkdgtDos4RuZRxPe/HZHHYyaMeZvi8xpjR8sNEzDD9SP+bHtwyAtGi0fRdVZ+
	 uYH9VkwxEVc4hgkLmvGQtb6DDEhFPHX87/1Q6XB5hLUxumNy2OvEFrQeg/2kkBwNygitg
	 N+2kn9KqSTBuQXqYYCUM4scjX4W2dt/qesN6JMdwNKxe71zlFR5PMOErR3bdmDbYgt3xl
	 r/idb+1de1sGZ0vmkN9SofqgI9Uf2qBe9DkHwzFSHBNhV8OGPMgX4tmQesr/wBVy5yZn/
	 OLOeG2onAZD5/Xs0ZCzX6e9Wk0MrFvq9Sm1KqVdVFBHcc/wEoaGKzStAYh+iMKyefjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tjWsRh43grVbU2FY1BrQUHWSdW4RpmYENAoE5looXu0=;
	b=CHGmEjP/zR6/4yjOOIZojwAkuoCvib9kLWWiP90I5pgQXo3iez5yIGHzbs+l0Cjy5moc
	 Edo6yzcnqk5rTzCCAoQY9ON63hwtKALlBfT8bydjPSHAAw62W2cbK79HXHjzM2cq4WYWs
	 3+3OMNFB30hVL8sKmimonVG4rk9PE9AHFXZ/NjE8n8I7aL0SqIKe1tyn8bK++vpnmsr+Q
	 aBAfOq1U/gdZTGpzwy0ssf+1yWh5TrGLrNs0XA7Uz3Z4ILtMT5KOw+K5IRua2zKfGcCra
	 z5dpU7EFOKsVtB1T1vMoBwGkuRAh4vRENS3VrVH3/eLSLBrizgZGpg2bnWjL/dN4giA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih4W0dkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753B2606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih4W0dkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E846B1F000D9;
	Fri, 18 Dec 2026 07:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577869;
	bh=tjWsRh43grVbU2FY1BrQUHWSdW4RpmYENAoE5looXu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ih4W0dkRjuJg9R/aLFeK7OHYcEMAxAAy1ZKdj5dJmWnXiLgr8cYeCkerKa7JGSKAH
	 0RmHKa3sY0Ay/1t17y8RLTjejwszH9bLzC+JGL6g31f0evLqEvV+6PljWly9YcyWFS
	 n3a7mwW9R1kdCatWm50m0UppQdBGRUhdLTufcxCGa5C8qWyFRBD+d6mqn7CSwt30fS
	 BNcV2E+Ys4mPIyDe/sK5KB1HmVfVeXkuLdnliFOTYxTNwbXnbMMY/bDd0zt/kRNMxq
	 /9miwpD0Z8PrdfIlJuO66sLLDAcu465aYwoWwIX7CHOJXZ5CvK1aYf9nVr32b72U4z
	 j11BMrGPmk3Ag==
Message-ID: <sashiko-outbox-276880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-pcache: drain inflight writeback requests before
 freeing cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bilal Hashim" <AeeSec@126.com>, "Dongsheng Yang" <dongsheng.yang@linux.dev>, "Zheng
 Gu" <cengku@gmail.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <179757704782.21560.11911078243335420161@126.com>
References: <179757704782.21560.11911078243335420161@126.com>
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
Date: Fri, 18 Dec 2026 07:11:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm-pcache: commit message contradicts baseline commit
  81ff7c16628f0
- [Low] dm-pcache: missing Fixes trailer referencing commit 1d57628ff95b
--

commit b6a8e728e7a02bcd4beae53cf47261a0d2edacc0
Author: Bilal Hashim <AeeSec@126.com>

> dm-pcache: drain inflight writeback requests before freeing cache
>
> During teardown, dm_pcache_dtr() waits for upper DM requests
> (pcache->inflight_reqs) to finish and then calls pcache_cache_stop()
> before backing_dev_stop(). However, background writeback bios submitted
> by cache_writeback_fn() are tracked only by backing_dev->inflight_reqs,
> not pcache->inflight_reqs.
>
> In pcache_cache_stop(), cache_writeback_exit() calls
> cancel_delayed_work_sync(&cache->writeback_work) without waiting for
> already-submitted writeback bios to complete, and cache_exit() then
> frees cache->segments via kvfree(). When backing_dev_stop() subsequently
> waits for backing_dev->inflight_reqs to drain, the completing writeback
> bio invokes req_complete_fn() -> backing_dev_req_end() ->
> writeback_end_req() -> writeback_ctx_end(), which dereferences the freed
> cache->segments in cache_pos_advance() and cache_pos_encode() and
> re-queues cache->writeback_work after it was cancelled.
>
> Extract backing_dev_drain_reqs() from backing_dev_stop() and call it in
> cache_writeback_exit() right after cancelling writeback_work, so all
> in-flight writeback requests and their completion callbacks finish
> before cache_exit() frees cache->segments. Also avoid re-queueing
> cache->writeback_work in writeback_ctx_end() once pcache is stopping.
>
> Tested in QEMU (x86_64, KASAN) using a 512 MiB pmem cache device and a
> dm-delay backing device: removing the pcache target while a writeback
> bio is in flight reproduces KASAN use-after-free reports in
> cache_pos_advance() and cache_pos_encode() before this patch, and drains
> cleanly with no KASAN or lockdep warnings after applying it.

[Severity: Medium]
Does this commit message match the current tree?  Commit 81ff7c16628f
("dm-pcache: fix use-after-free of cache segments on teardown") already
moved cache_exit() out of pcache_cache_stop() to dm_pcache_dtr() after
backing_dev_stop().

Because cache->segments is no longer freed before writeback bios drain,
the KASAN use-after-free described here does not occur at baseline.

Stacking this patch on top of that commit also leaves dm_pcache_dtr()
calling backing_dev_drain_reqs() twice back-to-back (through
cache_writeback_exit() and then backing_dev_stop()) while cache_exit()
stays split out in dm_pcache_dtr().

If draining earlier in cache_writeback_exit() and avoiding
writeback_work re-queueing are still desired, the commit message and
teardown flow should be reconciled with that commit.

> Signed-off-by: Bilal Hashim <AeeSec@126.com>

[Severity: Low]
If this patch is retained as a fix for cache_writeback_exit() and
writeback_ctx_end(), should it include:

  Fixes: 1d57628ff95b ("dm-pcache: add persistent cache target in device-ma=
pper")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179757704782.21560.=
11911078243335420161@126.com?part=3D1
