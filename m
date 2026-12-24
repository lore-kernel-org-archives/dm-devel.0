Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153787;
	b=11MtvlsEFRk5k0TJksiYvvLcwtjF8Nlo/12p2tz8PL3iMBAjgk4G+FAholO5PYM9h4vA
	 cer/ptOi+IILadp/Rswj4ofAlKf+jOSx2MFhCjivFFqtSTSWk31d/9gZY51NMpmRsvVD2
	 WbTrspVfL1hSQTJWaj7uLbMx8k0GogUz6DoQ0uexW740wnAQNUhAFEBb070//q7U8JbiW
	 3emS7pl64VuvguwDbiO1y9MrvRRtmdTyDcNyZ0rZ+JFc0rtz+Rd1yd0SF/4esC3VPOGiB
	 GpfDrPm1R8s0Qn8h6qetyHVRg8rbpuIQ69idvSUuUKXlmG01Khb0s5hwUnpQmaOwOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mIiVtW57OUKlLZzrQHvJXRJXFqI9HNtEWEBKG5zarYU=;
	b=w4jyYIwhXqFCf5ptE2KbGe+07XJQM0ebS6aPPzPJOSABMQBmqrcDoe6G+D3KpafNRiGR
	 4h2OGZDOP5F9M3cVvEQQ1OhH/BGoUPxul7ZU6N7mJQlhicyLQKnqEG+XYgzjXnbD8xIft
	 h02rI1FEN2wyQOkXCIN0AzNDxx1dHm53VnAPHhRTdWWAOISDRbBhRK5sgYCLaKUqVs/Ht
	 CS7xxqQMnRzejgEq/ifC0uS/d5unwLOPFxP+aVdFiOlbhou6kdNPaFz5bCFg/1KsQw3eM
	 YX5Kdhj2c1WEf7vpAOPKAY0JwgKQ6p5idLoZdEyoXVoBxopwunaXA9wF7njs1PKDM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi3PlU87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A8B606A320
	for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 23:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi3PlU87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1D51F000D9;
	Thu, 24 Dec 2026 23:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798153786;
	bh=mIiVtW57OUKlLZzrQHvJXRJXFqI9HNtEWEBKG5zarYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fi3PlU87WpKnB8fQOdUL2y52bfxqM4cJ4v6c2LpPykMSVy8WmlCKcH8DWmgFcgD5D
	 3l06XP9J+pDtOmzgE89PLyfVU5LvLU2xRBtGiXZ9HW533x9iYLt//wyZKZ6IYOVbKV
	 GNxtV7iJ5eUlwVqrok09t25b8gGh6qZuQZ0XUNlTltrrQTFIc/uR0+mW5BGWc/CIQF
	 WR0qtxsvI3LaLcLi0/3RntyM2a2/NS/g/McLxS0o4m7kpEUHEIM7ANmUygqfYTvBHl
	 4Dz8oq9fShb0e/eW9WC+XIqDzZX1IIhFmIzy1mu69paAtiqraXNK0aubf4OHZM3FS1
	 Y8eGutH8JADUQ==
Message-ID: <sashiko-outbox-287742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-raid: bound array_position by the device limit, not
 raid_disks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Misiurov" <andrey.misyrov@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev, "Jay Vadayath" <jay@artiphishell.com>
In-Reply-To: <20261224225936.66668-1-andrey.misyrov@gmail.com>
References: <20261224225936.66668-1-andrey.misyrov@gmail.com>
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
Date: Thu, 24 Dec 2026 23:09:45 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] dm-raid: wrong rdev checked for Journal flag in
  super_init_validation() [1]
--

commit 4604f3cc628a0813e4aab16ecbd069516d214d09
Author: Andrey Misiurov <andrey.misyrov@gmail.com>

dm-raid: bound array_position by the device limit, not raid_disks

This commit changes super_init_validation() to bound the superblock
array_position against MAX_RAID_DEVICES instead of rs->raid_disks, returning
-EINVAL for out-of-range values while allowing valid reordered positions on
shrunk arrays to reach the Faulty check.

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index 9da706dc9c68d..97cc58b0bb111 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c
> @@ -2420,9 +2420,12 @@ static int super_init_validation(struct raid_set *=
rs, struct md_rdev *rdev)
>  		 */
>  		if (!test_bit(FirstUse, &r->flags) && (r->raid_disk >=3D 0)) {
>  			role =3D le32_to_cpu(sb2->array_position);
> -			/* Bound @role before it indexes the failed_devices stack bitmap. */
> -			if (role < 0 || role >=3D rs->raid_disks)
> +			if (role < 0)
>  				continue;
> +			if (role >=3D MAX_RAID_DEVICES) {
> +				rs->ti->error =3D "Invalid array_position in superblock";
> +				return -EINVAL;
> +			}
> =20
>  			if (role !=3D r->raid_disk) {
>  				if (rs_is_raid10(rs) && __is_raid10_near(mddev->layout)) {

[Severity: High]
This problem wasn't introduced by this patch, but shouldn't the earlier
rdev_for_each() loop in super_init_validation() [1] test the Journal
flag on the loop iterator r instead of the function parameter rdev?

drivers/md/dm-raid.c:super_init_validation() {
    ...
	rdev_for_each(r, mddev) {
		if (test_bit(Journal, &rdev->flags))
			continue;
    ...
		if (!test_bit(In_sync, &r->flags)) {
			DMINFO("Device %d specified for rebuild; clearing superblock",
				r->raid_disk);
			rebuilds++;
    ...
}

Because analyse_superblocks() skips journal devices when choosing rdev,
that test is always false on journaled RAID4/5/6 arrays.  Since In_sync is
clear on the journal device, rebuilds is inflated by 1, causing
super_init_validation() to return -EINVAL when replacing a disk.

[1] https://sashiko.dev/#/bug/linux-006ad099-25a4-4d34-a1c2-392d16280f0f

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224225936.6666=
8-1-andrey.misyrov@gmail.com?part=3D1
