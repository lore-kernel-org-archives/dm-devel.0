Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687302;
	b=Z40bZS4NkrZpCGbN0EwZaRtkN7d8KrHngSlPs9KXVpbb8z0VpYjcI/rvmKAXdUhjuTiX
	 EyHci05eu4Mzkw+f6JxysapR/PImcL1ID3vsW6pg7MmqBsj4pD7xpIhzB8K85DiCaRJWp
	 Lu3nNkeLt7NYLnt78na5js1x+QOxkisg+LJ1KIyJUmxMxhscEi1pAeheFRCtjoy7v3nw/
	 ftqUvvgXVkOi2E8pu82q7neZIq75684YA9w4XScZit988g2knshuXNrAXkMlyBKfQTtfM
	 tszVvV6Wzn+FRupHBkqatXROh/xqZw5uaXbNRq8Vcpmc7TDymy7F214ZosUO1szmcgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5OkBAGUdXndoux3AfrYBa+oy1ThlSpov+38EFrJNax4=;
	b=i/h35TKcT4/L0C0OzWHnJxfhSMKc2qtSvwPgTgS+8QwPml8jKXSgcyBTqYsRDtFh23ZR
	 G7vG0UcpowEBhCVdRT3NT8tWyiU1Ey6j+tZ+mMEer2evrrInrlz3LHiv6NsMpZXhoY2uj
	 9nP0WspUa4BJFi1pJ4PXoUEWke7LwlUm9TR5pyLiyNtp0zwGZrcoc12WpBS5ndNXb23TJ
	 Ljvw86ey+/GrmWIcOfc3Ry8pvhpKiZGlwOY66JuJzg5F3h+6U3CezbVkysOUcS6EF+IXZ
	 L4ArBYzZ1muAUOWC+CZohVEc9T+XGRjCabB046sEF2hUizQRIZ5Nq3/dGKDASybxsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj4dFLWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C655F606A31F
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 03:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj4dFLWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262A71F000DA;
	Thu, 31 Dec 2026 03:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798687302;
	bh=5OkBAGUdXndoux3AfrYBa+oy1ThlSpov+38EFrJNax4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hj4dFLWZD8qCwufmh4kT4obd1RzvsMRYfGyRALEub7kQy4F5Ngf2wURWgouGJQ3vp
	 uUg7Ihxaj8EuZ/eR7WP0kk1bKtucmFlczFJsuZGjPznhy5tx3ztPWt8RfMpkoRCQws
	 WjUDEdTtDvoAG95Rbf3xWcWibQhTUqhN1JSIEIlF+zHqUArBbxhlNgoU2funpP4nRv
	 h5UtQ2Uk7TG8it+4FeTb1LU4N7Gk2Xcnjn2SHnImAhFLQRtGV9b/y486ExhBCSScmI
	 0kVY+AfsjWltvuc16y69IeTJQQ1MGNclndzBQlAMuihm0VEam3YVveyVyCKibSVSXE
	 JvcHMIHtUUrRg==
Message-ID: <sashiko-outbox-293527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm thin: zero-initialize pool metadata struct on
 creation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanye Ma" <yuanye.ma20@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>
Cc: "Benjamin Marzinski" <bmarzins@redhat.com>, dm-devel@lists.linux.dev, syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
In-Reply-To: <20261231031640.448702-1-yuanye.ma20@gmail.com>
References: <20261231031640.448702-1-yuanye.ma20@gmail.com>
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
Date: Thu, 31 Dec 2026 03:21:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dm thin: missing Fixes trailer for commit 5a32083d03fb
--

commit 1ab2fef853fe0467ca8cccd415c459cbfda6ae3e
Author: Yuanye Ma <yuanye.ma20@gmail.com>

> dm thin: zero-initialize pool metadata struct on creation
>
> The pool metadata struct is allocated with kmalloc_obj() and only part
> of it is initialized before the pool metadata is formatted: the space
> map root arrays (metadata_space_map_root / data_space_map_root) are
> only partially filled by dm_sm_copy_root(), which copies the root of
> the length reported by the space map. The full arrays are then copied
> into the on-disk superblock by copy_sm_roots(), so the uninitialized
> tail bytes end up written to the backing device.
>
> Zero-initialize the whole struct so that the superblock written to the
> device contains no uninitialized memory. This is observable by reading
> the device back, e.g. a partition scan over the device branches on the
> superblock content, as reported by KMSAN.
>
> Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dedd08eeaddccb89712ee
> Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>

[Severity: Low]
This fixes uninitialized space map root tail bytes introduced when
metadata_space_map_root and data_space_map_root were added to struct
dm_pool_metadata and copied in full by copy_sm_roots().  Should this
include:

  Fixes: 5a32083d03fb ("dm: take care to copy the space map roots before lo=
cking the superblock")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031640.4487=
02-1-yuanye.ma20@gmail.com?part=3D1
