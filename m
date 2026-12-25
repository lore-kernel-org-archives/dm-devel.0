Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221332;
	b=0K+p4BGRXd+Pz2vKB2bvz41c3cEohv5BSyXdKuCqRli1ugbaAjOF1qFvOZDrx/Fmu9a2
	 gpNDLMxRBAcrS+2M2UQDMNqhPvy5ebO+qOntfvt/tdyapFdRcMFHfWP9Hjl8dO7GDnoYT
	 22SC6hF2KSQhSK8mUeCtT1DZsL4bbWd893GIVX2mPCoKEPw01djfbfmVYTidy9DCvMwNj
	 gb+oDJEwLSjR3AB91y5U0siu448NAv7FnuYxjeRktu+gh7udkKnM1xIpTsd8qTqr4yx38
	 39lxTrfbq6iiPdtGpPRe+iYR2ij/VlvuTKDBvFj6satt2d2a2jjZEcuA5Vz4nc99GVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YT5FhsNfLorvYFNOdRg9y8s6gey0ebhUtsBp9hsJ1h4=;
	b=25MLXQeG+ZFxXYSt1xTBPxYcAMudlUVqBg1XThmWHFSya/Wb2P9gJkJjx/iRUrvOg/nl
	 5Yazxyzsp8ahyQbrE6oUd33DcnDQTpOwlHjdqVrSCznRGeaRbeRjNtArcLs8olC2jlcVG
	 Gp6tggBXWoMQhc8o1hawLAGwPEVcL0ON9MqGpH/Skyfab3n3iBEVsrlTmvoz+4FG/QX2A
	 iczSyB8D3049cPWihrJgQ95UxqDeDqrfelASlvJoATdG0A4bJwyNQFK63P7v8KPn4sOek
	 ZMRo70fxmZtDGTW4WvIGjImcuXTRxlnkq8cArAhd1L2FA53y0jIeSkw9kp0GAPC9VMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyNb1X1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAB4606A31A
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyNb1X1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C1E1F000D9;
	Fri, 25 Dec 2026 17:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798221332;
	bh=YT5FhsNfLorvYFNOdRg9y8s6gey0ebhUtsBp9hsJ1h4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyNb1X1+yvlJhbziBlE4TB+bv0HwB2t9K3RVJyAjn8IYNauJNastFLkm7kXcG38/U
	 ILZVeUgpzdq+5vR2ZnMf3JOy3Po+gaIvXc8esSf9RcWuOq7osHNxgKUaabVqFfRvUg
	 z3lPFyfLLWhyGUnsa+liVIfR1B99gZbIHnhTwfB2UhIKLWlorhyCN7sDDKSHnm+CNB
	 UaaAKFDWUH5CBqA3IolKvZwMDDPxqIL5lyKoIn0vAYeg5OBhCcl8c3E3A9XZvTKFsF
	 2WtIjDIz3lCkgpXzuJpfHdY+BE6F478V7rGiRdZR1eKeKFiymAyWuXBjnsi/NXnSx3
	 HCNY09H2KReIA==
Message-ID: <sashiko-outbox-288382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/9] dm-zero: report the target as a hole with
 SEEK_DATA and SEEK_HOLE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Ellenberg" <lars.ellenberg@linbit.com>, "Jens Axboe" <axboe@kernel.dk>, "Alasdair
 Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Stefan Hajnoczi" <stefanha@redhat.com>, "Eric
 Blake" <eblake@redhat.com>, "Christoph Hellwig" <hch@lst.de>, "Ming Lei" <tom.leiming@gmail.com>, "Ville
 Baillie" <ville@vmb-tech.com>
In-Reply-To: <91d7d2d276fde0174e6ab57785ab632d20f0879d.1798220518.git.lars.ellenberg@linbit.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
 <91d7d2d276fde0174e6ab57785ab632d20f0879d.1798220518.git.lars.ellenberg@linbit.com>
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
Date: Fri, 25 Dec 2026 17:55:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm-zero: zero_seek_hole_data() reports cached buffered writes
  as holes
--

commit 0f0fa0ed30a33195e118009dcc9d0ee8449e5531
Author: Lars Ellenberg <lars.ellenberg@linbit.com>

dm-zero: report the target as a hole with SEEK_DATA and SEEK_HOLE

This commit implements the ->seek_hole_data() callback for the dm-zero
target so that SEEK_DATA reports no data and SEEK_HOLE reports a hole at
the requested offset.

> diff --git a/drivers/md/dm-zero.c b/drivers/md/dm-zero.c
> index 9a0bb623e823f..edfd0b8574680 100644
> --- a/drivers/md/dm-zero.c
> +++ b/drivers/md/dm-zero.c
> @@ -59,6 +59,13 @@ static int zero_map(struct dm_target *ti, struct bio *=
bio)
>  	return DM_MAPIO_SUBMITTED;
>  }
> =20
> +/* Reads return zeroes and nothing is stored: the whole target is a hole=
. */
> +static loff_t zero_seek_hole_data(struct dm_target *ti, loff_t offset,
> +				  int whence)
> +{
> +	return whence =3D=3D SEEK_DATA ? LLONG_MAX : offset;
> +}

[Severity: Medium]
Can zero_seek_hole_data() report a range as a hole while buffered reads
still return non-zero data from the page cache?

After a buffered write of non-zero bytes, blkdev_seek_hole_data() calls
filemap_fdatawrite_range() and waits for writeback before querying
bdev_seek_hole_data().  zero_map() silently completes REQ_OP_WRITE bios,
leaving the written folios clean and uptodate in file->f_mapping.

zero_seek_hole_data() then reports the range as a hole, while a subsequent
buffered read() hits those cached folios via filemap_read() and returns
non-zero bytes instead of zeroes.

This violates the bdev_seek_hole_data() contract that reported holes read
as zeroes after completed writes, so tools combining SEEK_DATA/SEEK_HOLE
with buffered reads observe inconsistent contents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798220518.gi=
t.lars.ellenberg@linbit.com?part=3D5
