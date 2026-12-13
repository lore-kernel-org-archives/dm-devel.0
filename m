Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797129482;
	b=V1NA5lR+n1OMzRxXxOQ+2JewnNFI+gVFPcvsDobTL29AywlxksbRd8TzURGL2gtzBxw6
	 Q1YeTGEDCJyMEwuP4ZyH7wpIeUXhH83ai6J6OrdCoWdOvdLxJbR5ckTWzYVKIz112mmbF
	 00fDzons4WcSkGFqMa1EpFo3uK2+DwYssk3ijBLvCx5C341mhPUhKDdvXPVKvMgN33Z26
	 MOIRPDkr1Fk8kfASjIDTDUDNHI+Akw9Kv6jVjVqT9lcmGPJ/8Z3t5hFVbrMWOHaeM0T1A
	 cqXzpTWo9CptD+/uokswj4S5hxudaWU3fhycXaP19BwSPjEdabPjbOFjsGiM1uHK9Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
	b=oYaqYk/AsguGGxk507C9SOvC29Wy8T8e2R3MGC1JkqfVz0J+3Xc9qx/Mv1vjrzd8AvPe
	 3rjQw96DWtNzLdEp5FYJS5qCQgSCRWHiu6q03JEKi+XHaqkGc90yu1Ojf8iqE3MARFAqx
	 hMdubfPRFoqGJ1zHcyxb7fX+v0WB2elVPdJAvZTeulj/NuAZNCBGHYTl1bSrO9VlNH0hu
	 vEVw7cgsyDITVdsxMcULOIP3qePXsdUcHKOkKUn2/+I1CyQOQyEeG+bBWkeoxzCGyMe0R
	 RNkNxDm0K92ctmuNxHw0h5sGLtv+dSpph3HCt6Bux7lRtIw63aieUNc/6cS5go8GGkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJvEfhnT;
	arc=fail smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95360606A327
	for <dm-devel@lists.linux.dev>; Sun, 13 Dec 2026 02:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95360606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJvEfhnT
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so566246a12.2
        for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 18:38:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797129480; cv=none;
        d=google.com; s=arc-20260327;
        b=pX/6Q8elgYeoHk9sEBaWOEWysi9enmq1SH7Q2EirtCWWq6yuxfeoPONGcH4Ks1wk93
         sNUB6GNnVK519q8N7G9xPY2R8IwNqevnlgSwKiqx+MS152reeFviVGDkguZEnbM8bATr
         Od90G5WOwobri0Xz4CJJX0Iq7I+JV2CK4JwBTHb+/mHDKrOaNvxB5/c0mgkgSLu5kKhz
         /oMYoq/sg24r3CAqL8TGQhaTHUuzjLW8DHFMOjM4t06eNrj25AiQeHmRlj3JZay3AOtl
         kLEqx6P5lcmMVUdxGYThHRfaUmwDBtWICvap9hsQTPQAtA32ewBilOWxd7XROaUSv2El
         5j/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
        fh=8dUfkNDMrT/B9qBp15xZjEa4WGY3To+QP0JJZXEuRB0=;
        b=YHGfeS14Utx5bR/KTnQF4plEg+kgUvcgCH+9FIIpCb1xwS+gQVCebu8H7ZLuaRms1O
         f9Z83BjASp2DrsBmXyPBBhABomyxsNFYrBzemH3KFkUi2j3fR5O8l5mM+f0uf3108Byz
         bvgdP+rNdvjQMD9CZIqe2zqjckNmu1GqqnUEtd1xEk8ie9CnPxZdYH1cmr4Z7nmBnGxy
         oEUW1F92H3FOTAKWGFnKxZSkD4Yb9Pn2HaaYJGMbURymnpWpnayUNXtto+0uYUNmoliZ
         zxSabrq0WxQeUogGF8x+HnNarXJAO9f1rr/Sw1vwGGqnBco3qn/IReeheuOLbyBQQW6s
         DJ1g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129480; x=1797734280; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
        b=dJvEfhnTY4O06yKZsfSbGzP9ia5t2vta9jFzdqU75rEq2FEArGXXnT13VHXk2eb1PJ
         sl5MyB4d1+LrXmd+63ryJwgPluW9taBkINY1myJtw8QZIXzePMkTBQMwlgrW8+FNuY1J
         D9mFGy3bp2teYeBj4bjyofXqvGiS0tBwLeZR5s93axCfZRu3rM6BcYIab+FqkH9cpGlu
         lyYfTrnVrYqF4CuQzNL3WfAlEw5GQK2GiZtP3h0mpil25o3o6F9EkPW4DnSK6Ych5IIw
         0EtScXFe9ykdD6qTs2mFA28P4VmH6AxxhxPrOJVMenMEevB9FaM82E+Onbic7c8hF6NY
         J3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129480; x=1797734280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fpZ8PRH4ZxkZpgR3H3k1bki4dy4AV8pvDzm1JLvM63w=;
        b=rtLJNyqmT+o77Xs0l+KYQaViqS1lsGbK5QyfbRhTuHVyqvkV5jcI6edoYZuJeNl3zS
         8eZL4Um6HxWgfFlW13fj1IJ5tMyVt9o39Zv1u39VMZQCmYpwpVIqmXQUewGBov7Jm8ug
         gR9Vmfo+xUJI4X/Px4sl2JBgQDQnnZE71xfLonZs2weEM+GkDl2BHLS3T+fgy9Fqar6F
         Dl52FumtJkYrHLuLZszWryaz18b7NQ5dmotxiIn5p9PVp3lok+2hNu9MMUG101VqWD1E
         U0t+vPNPkkHJV3LgMpbeyatb+8P45mIyZ7vfSHKXCOYrecPFzw9QcRXrRI63PGQ9wmc9
         Is0Q==
X-Forwarded-Encrypted: i=1; AL+hErEZBKVOUj904NLN6OOO/Ymvc2ef1f7yh9UJskr3GT7HGjBGyz0iSD4egAVUKUVo8QGVb0FrGeJGwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFeSFpD7y+QBVPsWhOq8EoaJVrRJaA+obiDPyKOpujx/RZC+TAV
	6um7Yp+UisZjXXpJB6h+TTUEkJ51tqFCsMNijL0qe3r7Ls2uIboNmumVO86Nn5r0kEkLk8qlQW3
	254suHKCyyTf516ep3SzWedb8eHnVcrA=
X-Gm-Gg: AZFdTZessWZXB3lXPdAcJBxWnS0PS1SSoDXih0QVDq/grtt6qbHTyb0fsPWZ8NSoO3Q
	oYr980bRX+vvQL5ROpUijCNsFtOhS9k+yHiOZRJtYFLuRfKkh1vykjWiU3Dq+QzCVtcXxmZAq1U
	e9hWNgeKzN6OrKtyK3k6q2ynUiQ8ur0w52Omm/bRScu0AGncE9MncGdc3SDOqh13keg0D3gz02K
	kV33pCnRcD6n9M0u1Id+svvVKeP3BH+Xm8yMAiwa27VlQaPAvzbib5pfNRoi1uKxrhWNlOG7N0B
	NAgFPK8uHQm9W8OwtOvaMsuYVEPkpTorJ9PA8DVIfUBA6Ak/qR7kRknUKh1FWMHTKyuxcpsZQ+G
	aA7Y9667u9xkorfK0xyVtEbLmWnlDqPWMHiwos24=
X-Received: by 2002:a05:6402:13cb:b0:6c5:fa3:fa39 with SMTP id
 4fb4d7f45d1cf-6c50fa479ddmr43779a12.35.1797129479613; Sat, 12 Dec 2026
 18:37:59 -0800 (PST)
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-kbug-l2324-v1-1-1ee8f0815474@gmail.com> <sashiko-outbox-265370@kernel.org>
In-Reply-To: <sashiko-outbox-265370@kernel.org>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Sun, 13 Dec 2026 09:37:47 +0700
X-Gm-Features: Aa3M54otYmj8Q7urJ0TaADu_Fv-Yv4YMdTGOk8LdWXPIcs6ftPwH_cosDKQsVI0
Message-ID: <CABjBT5X-53R+E-Ceao_xAX+mhiiMy+UCdSqiGnruPv57jd3U-g@mail.gmail.com>
Subject: Re: [PATCH] dm cache: fix discard limits on large origins
To: sashiko-reviews@lists.linux.dev
Cc: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski <bmarzins@redhat.com>, Joe Thornber <ejt@redhat.com>, 
	dm-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 10:13:34 +0000, sashiko-bot@kernel.org wrote:

> Can allowing up to INT_MAX discard blocks exhaust metadata space on
> suspend and stall cache_postsuspend()?

Right, INT_MAX was far too high. v2 refuses a table that needs more
than 2^24 discard blocks. With that limit the discard bitset is at most
2 MiB in memory and about the same on disk. Every table accepted before
the patch needs at most 2^23 + 512 discard blocks, so none of them is
refused.

Suspend still writes the bitset bit by bit. Measured in a KVM guest, it
takes about 0.75s per suspend at the limit (a 32PiB origin) and 0.04s
with a 1PiB origin. The v2 commit message states this cost.

v2 still does not check at table load that the metadata device has room
for the bitset (about 2 MiB at most with this limit). In my tests, the
largest table accepted before the patch now needs a 4MiB metadata
device where it needed 2MiB before.

> Does raising discard_nr_blocks to INT_MAX expose soft lockups in the
> discard bitset loops on CONFIG_PREEMPT_NONE and
> CONFIG_PREEMPT_VOLUNTARY kernels?

Yes, for v1. I reproduced it with 2^28 discard blocks on v6.18 built
with PREEMPT_NONE, which gave soft lockup and RCU stall reports and
suspends of 12s to 27s.

v2 keeps the count bounded at 2^24 and adds no cond_resched(). On the
same kernel with watchdog_thresh=1, a table at the limit suspends in
about 1.3s with no soft lockup or RCU stall report.

v2 is here:
https://lore.kernel.org/all/20261213-kbug-l2324-v2-1-242c2468865b@gmail.com/

Anh
