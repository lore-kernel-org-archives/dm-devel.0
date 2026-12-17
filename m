Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497371;
	b=Rnw30LtYIcHYeUsBTyuGMlkkHTKJrirGh5mPe6oRuivjtDhdgvP/CX2j2zvfJuYrMHaF
	 Pb/EnKpr/PgyV+Ki/D59F/ndxCiWdePFGNZ9sDZ8d+b2mFfp0uLuRMDSR/+475ool/mt6
	 JrP337RVgApRQxGCPneCWDT6K+KtEpOI663HnqIYGYxzqzy73C+3utWL2QSPmWg1eNwyI
	 lepWQywozBSTDFHc2eDvu0iylTNChr+O5UGCnRONuKxK6nnuC4kfZGfT5wolF/TZuRkZa
	 G4Xyw6ZsGst6Q/f9HI25WlPHkfH2x6AHu3r0Mpdn7DrjB7M+aBRuzonFJH5S86O6BSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u4AYhau6vPzeKlirXmCEJVLhMrCwjp5n6AnUkeu1xSw=;
	b=Xwe2xnfk+spp3ISbEjnwnLPbpnEoUSD01lOqbufHRW5B076WILz8yvdwxPMYDcaGhPtI
	 GhKDL0/zWLg/8h1+SuhpPf9SdCwl22r/0SnvLQ4pgv8TlLnjhS0+vCw7+9uEOYuSsUSmk
	 37lv1zlESNnSovT6Nno49c9wQWZ51RGUaIuYHGqF1Goehw6JSehUea74dBNUn/3klYTZI
	 IdgQYOhtMF5JS47JA6Ln28jeQ6lSmIahep40F7GjO/J3vPq0S2BLth7iizSrExq0ZJw2e
	 zos/gzMwpkCo7RtBpsScXJXb/QMndRzdyfT9BM6L9KMTfYXdZ36eiul8zS60bygxScQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrAdF5j7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB14606A33F
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 08:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrAdF5j7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6851F01565;
	Thu, 17 Dec 2026 08:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497371;
	bh=u4AYhau6vPzeKlirXmCEJVLhMrCwjp5n6AnUkeu1xSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RrAdF5j7gZI8PqSHijGkZOB1hzqykt5emxfhkMa9C6HveOqgPN24HjPqydBI5TWwT
	 5hThW62LrgBbSDt0xZ05PwQO8il8+pZYy7sLXJFusBIip8KqI9Mtx0PPGtSxW0zYpR
	 s64Nkbb+Je2F4hCJ6l3Aa2aGDlnKdUijRTwskL/VaNnDQ6UqFND/ScIig49hH20pIK
	 kCW4FPWC4ulktZs9GBQw4klfNmVaYItzsSqbwEf705MMdbMUm2laH1vipCdrnrdu/B
	 9wXAQov38xWd7Se1/yaqzeG2JWBPq5DVBawSiMDN4SseXW1h4R4WisjXW21mr9YPRT
	 dhm0aGe6kYzsA==
Message-ID: <sashiko-outbox-274820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dm-integrity: validate recalc_sector alignment
 in superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261217082656.470-2-luob87709@gmail.com>
References: <20261217082656.470-1-luob87709@gmail.com>
 <20261217082656.470-2-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 08:49:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm-integrity: dm_integrity_ctr() misses dirty-bitmap
  recalc_sector check
- [Medium] dm-integrity: dm_integrity_resume() writes corrupted sb
  before alignment check
--

commit 447fdb0a6c330e4dcec6072eeb506643640aaa35
Author: Bin Luo <luob87709@gmail.com>

dm-integrity: validate recalc_sector alignment in superblock

This commit validates that sb->recalc_sector is aligned to
ic->sectors_per_block in dm_integrity_ctr() and dm_integrity_resume() when
SB_FLAG_RECALCULATING is set, and zeroes ic->sb->recalc_sector in
dm_integrity_resume() when merging saved SB_FLAG_RECALCULATING onto an
on-disk superblock that lacked it.

> diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
> index 6968e38888db9..09e98e5d0e94e 100644
> --- a/drivers/md/dm-integrity.c
> +++ b/drivers/md/dm-integrity.c
> @@ -3945,12 +3945,26 @@ static void dm_integrity_resume(struct dm_target =
*ti)
>  		goto skip_writes;
> =20
>  	if ((ic->sb->flags & flags) !=3D flags) {
> +		if ((flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
> +		    !(ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)))
> +			ic->sb->recalc_sector =3D cpu_to_le64(0);
>  		ic->sb->flags |=3D flags;
>  		r =3D sync_rw_sb(ic, REQ_OP_WRITE | REQ_FUA);
>  		if (unlikely(r))
>  			dm_integrity_io_error(ic, "writing superblock", r);
>  	}
> =20
> +	if (unlikely((ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
> +		     (!ic->reset_recalculate_flag ||
> +		      ((ic->sb->flags & cpu_to_le32(SB_FLAG_DIRTY_BITMAP)) &&
> +		       ic->mode !=3D 'B' && dm_integrity_disable_recalculate(ic))) &&
> +		     (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)=
))) {
> +		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
> +		DMERR("Corrupted superblock, recalc_sector is not aligned to block_siz=
e");
> +		dm_integrity_io_error(ic, "superblock check", -EINVAL);
> +		goto skip_writes;
> +	}

[Severity: Medium]
Can this write a corrupted superblock to disk before the alignment check
rejects it?

When ic->discard_keyed is enabled and the reloaded superblock lacks
SB_FLAG_DISCARD_KEYED while already having SB_FLAG_RECALCULATING set with
an unaligned recalc_sector, this block leaves recalc_sector untouched and
calls sync_rw_sb(ic, REQ_OP_WRITE | REQ_FUA).

That persists the irreversible SB_FLAG_DISCARD_KEYED flag (and re-signs
the superblock via sb_mac() when fix_hmac and journal_mac are active)
before the alignment check fails the device and jumps to skip_writes.

Moving the alignment check ahead of sync_rw_sb(), after handling the
SB_FLAG_RECALCULATING transition, would avoid writing a rejected
superblock.

[ ... ]

> @@ -5395,6 +5409,14 @@ static int dm_integrity_ctr(struct dm_target *ti, =
unsigned int argc, char **argv
>  		ic->sb->recalc_sector =3D cpu_to_le64(0);
>  	}
> =20
> +	if (ic->mode !=3D 'R' && !ic->reset_recalculate_flag &&
> +	    (ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
> +	    (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)))=
 {
> +		ti->error =3D "Corrupted superblock, recalc_sector is not aligned to b=
lock_size";
> +		r =3D -EINVAL;
> +		goto bad;
> +	}

[Severity: Medium]
Should this check match the SB_FLAG_DIRTY_BITMAP condition used in
dm_integrity_resume()?

When loading a mode 'J' or 'D' target with reset_recalculate and
dm_integrity_disable_recalculate(ic) true, an on-disk superblock with
SB_FLAG_RECALCULATING, SB_FLAG_DIRTY_BITMAP, and an unaligned
recalc_sector >=3D ic->provided_data_sectors bypasses this check.

It also skips the later dm_integrity_disable_recalculate() check, so
dm_integrity_ctr() accepts the table and snapshots the unaligned
superblock into ic->sb_copy.  dm_integrity_resume() then fails the live
device and restores the unaligned ic->sb_copy instead of rejecting it here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217082656.470-=
1-luob87709@gmail.com?part=3D1
