Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417195;
	b=eG3j9inaBd+j5Q1AhuISdSGinobhzeTZ/ru45lxQYKVmSMtuMnAHfWS5zI2SA6NGBzYP
	 X9xrRKkaEosvpRkalo+gaDauaLftLFS9okUt9ycuX+wTCO52zp8ynSgFuKTgMPYgdj4IX
	 +E12iGPvcBI9JSEhVE3q656huUnuEoo/DifGMoxLvzY8WlIpadmA6Civfcg7tpijqV5au
	 1MNIVgF3Cpftan7iJLlUGpf/mBZ5YBTzjtFdg2g7Hs+XFZoSpHQIUoUA3ZbQg2AGZtS6m
	 NWloQ5jLn2YXbK6Od3wOlHcma73x/EYTV84DnYqYlVz6SzhrDW8WNJ8RnsS9GLgMNYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TT8PVWSqs0T+MvuJy/tpQme8S6Ymu+LvWuGt7Y5Ga/0=;
	b=Uswnx1S4Zk4aNjfv8tSxQxYl1B5mD3L4Qb9btT5wTYM0HZGBlnfPTt4i6J4e21rxxJOQ
	 pZzhOACpEife1pPDn2lqsY4vhxuUnt3sxB29hxaFnLOfeFtsvw1JYebxHeybB57h5fTWE
	 Jryk4whXi88iZIkExImSjPcDUDu4gup1v5BLfRqXTsMBZAwyjiNas4XEE/QN6J3NCTGx8
	 Lw+Voxod/znut9FjRjIduCwH5tn9Y0PrM52wlumgXcKqL8pvlm8LvnevToZS/j1PQ5/yH
	 PiVJFGWmXvJ4ZeQLjx4Xk3yfp4Y4OewK5dw567opmO3mdhMEBiFRuF7QTXTYkU1XNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtVpD7h0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D30606A32F
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 10:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtVpD7h0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736571F0156F;
	Wed, 16 Dec 2026 10:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417194;
	bh=TT8PVWSqs0T+MvuJy/tpQme8S6Ymu+LvWuGt7Y5Ga/0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FtVpD7h0QX9pRm+A4oNK1tUd5ny3MVkdjxbe63WAKiLYB8neVE1sNLvdBn5fhSAgw
	 ZoYNmLpOm+mjUERlLM3PwLV551iPuP1vMj21d5kxhRktYGSBOrgklKSaTRdCxk3+b/
	 0Am/dPT4nR2Z4DoHpbZi/X2UwBOAxW4jQhsixH6WqZyOpvXlYGNWwA7yiP3Hv+vESo
	 YCjUCBU9hcI4sTwH0WmGMHWj6LDH7pZApOdjt7ABHzu2vC6rd/ednOSD/k34n/d26k
	 BQap5+4HDvrXXimyKY3s4Oa81zN/KE2vwlSevbU2yrtItgZ1W2X6tdEBehVoCNZGzh
	 qxcGoxNl73X5A==
Message-ID: <sashiko-outbox-272767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-verity: document the per-device verification
 workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, dm-devel@lists.linux.dev, agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, bmarzins@redhat.com
Cc: sarthakkukreti@google.com, ebiggers@kernel.org, bgeffon@google.com, stevensd@chromium.org
In-Reply-To: <2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn>
References: <2026121618275562926dldI9YZxdvJ5Ovov1it@zte.com.cn>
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
Date: Wed, 16 Dec 2026 10:33:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dm-verity: documentation describes unimplemented WQ_SYSFS
  workqueue
--

commit 90fdd26d2bd658208da787393073a4d5ff5d2162
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

dm-verity: document the per-device verification workqueue

This commit adds a "Workqueue tuning" section to
Documentation/admin-guide/device-mapper/verity.rst describing the
dm-verity verification workqueue naming and sysfs max_active tuning.

> diff --git a/Documentation/admin-guide/device-mapper/verity.rst b/Documen=
tation/admin-guide/device-mapper/verity.rst
> index 9e9d4b8157c03..a9f20f3ffd3da 100644
> --- a/Documentation/admin-guide/device-mapper/verity.rst
> +++ b/Documentation/admin-guide/device-mapper/verity.rst
> @@ -321,6 +321,29 @@ is available at the cryptsetup project's wiki page
> =20
>    https://gitlab.com/cryptsetup/cryptsetup/wikis/DMVerity
> =20
> +Workqueue tuning
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +dm-verity verifies hash blocks in a dedicated workqueue named
> +``kverityd-<device>-<id>``, where ``<device>`` is the dm device name (for
> +example ``dm-0``) and ``<id>`` is a system-wide ID allocated at target
> +creation that distinguishes multiple dm-verity targets.  The workqueue is
> +created with ``WQ_SYSFS``, so when ``CONFIG_SYSFS`` is enabled the stand=
ard
> +workqueue attributes are available under ``/sys/bus/workqueue/devices/``=
::
> +
> +  # echo 64 > /sys/bus/workqueue/devices/kverityd-dm-0-1/max_active
> +  # cat /sys/bus/workqueue/devices/kverityd-dm-0-1/max_active
> +  64

[Severity: Low]
Does dm-verity actually create a kverityd-<device>-<id> workqueue with
WQ_SYSFS in this tree?

In drivers/md/dm-verity-target.c, verity_ctr() still allocates
v->verify_wq with the fixed name "kverityd" and without WQ_SYSFS.

Because __alloc_workqueue() only registers sysfs attributes when WQ_SYSFS
is set, no /sys/bus/workqueue/devices/kverityd* entry exists at runtime
and the documented sysfs commands will fail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2026121618275562926=
dldI9YZxdvJ5Ovov1it@zte.com.cn?part=3D1
