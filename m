Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483183;
	b=F/AbaZFCYWZ/BDkL8u7IvndswPdxqJFavAf/skou/ErRW7suVd+sjW2gpHNhJcVPW+Vb
	 beQUfqc+pIlhaE3I4G2s/81Wk1qmACSOG+xZnQ+q8HKCvWlVDtP0R24xF+d3YGzvjI5lj
	 206WQ2OnGchK1KHD6U4ucaNRn9BQhVkzuIMY13dAgGS+funMOprW1/mxtMtUw+m9k9mSV
	 KUOrg/I5Vw5TFPNY71YQ3I9cZpBWJXq7E2DbK0Df35UkWv2yl8IPeKouWb1nV74g8pN9G
	 ir3c4BpyHNg8eQRX2BrEmPVD9a7SrD4jJVqxiNnqUOj8+C9GTSg8p0mFb2IyjIyacVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6gO/FTM09UCWZxg+zEHVu2xvdjOAFQGvsjuHd0KuuI=;
	b=HbFTsjPhGjP12boExbq9PIo8zkRIhLchCgy6ak1K9yIbA3AUOe7kxkZNeYjeoLIueI1J
	 nLPCck6XC1JhdZBr2joCJmiAVk7jQanHyrn4VYA6vHM6K77BDiAgXqUqxxOr/rwerQs8a
	 H2p51T/l7drxjObftyhomMQAXBUgjZP9yj6iGkTwnkm4B6IPpK+nP9FyfuerQbx9mtnKw
	 1bn3ztX6iiVz33Est7DTfXwSgFrO92jGO1sOV5tFcJhAuCFKv5fHF/Crwq1BOG3LIzHXf
	 zqek8lrYrjajqCG/fhXZZAsGk4pgEKH6ZQIISgn4SZrPdkG48tDigkJReI8+heenmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKF5pa5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1F6606A31D
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 04:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKF5pa5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4011F00936;
	Thu, 17 Dec 2026 04:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483182;
	bh=i6gO/FTM09UCWZxg+zEHVu2xvdjOAFQGvsjuHd0KuuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SKF5pa5+doC7BzCBilLVpQPNzUq9HG0GI9ZTMrHywzjCYIwj0IHyD+hY+UruV4OD5
	 Dqj7uHznGOk9/gt9xF4QXWmlPb955Gr2iInxLKwuug+E5etjd25D9aN9mYQC79Xs/5
	 nz4+ibCnYpRw3Pi498la4ZkIhYG5589wUcmdChuwX2I9GpZgy6bxEJeF+VWb5xMGsO
	 3Lkm/otyOIznXZd0TBjjWeIw3jug4Gz6zksKQeyIp8t211XhZHRDntKTQzXJGGkqXk
	 BIwGAKYHCjDaRXHAx+7QUcAix8yGgbO4xWAAnlnJYmVgThLX9OQfHq7ihJlt5of2tj
	 bxs3ihs93N+2Q==
Message-ID: <sashiko-outbox-274479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dm-integrity: validate recalc_sector alignment in
 superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261217044144.492-2-luob87709@gmail.com>
References: <20261217044144.492-1-luob87709@gmail.com>
 <20261217044144.492-2-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 04:53:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dm-integrity: recalc_sector check in dm_integrity_resume()
  bypassed by flags
--

commit f25c7474ee2c05245b34e109896d61d6a45ce3c4
Author: Bin Luo <luob87709@gmail.com>

dm-integrity: validate recalc_sector alignment in superblock

This commit checks that sb->recalc_sector is aligned to
ic->sectors_per_block whenever SB_FLAG_RECALCULATING is set, both in
dm_integrity_ctr() and after re-reading the superblock in
dm_integrity_resume().

> diff --git a/drivers/md/dm-integrity.c b/drivers/md/dm-integrity.c
> index 6968e38888db9..9924d423caa3a 100644
> --- a/drivers/md/dm-integrity.c
> +++ b/drivers/md/dm-integrity.c
> @@ -3941,6 +3941,14 @@ static void dm_integrity_resume(struct dm_target *=
ti)
>  		goto skip_writes;
>  	}
> =20
> +	if (unlikely((ic->sb->flags & cpu_to_le32(SB_FLAG_RECALCULATING)) &&
> +		     (le64_to_cpu(ic->sb->recalc_sector) & (ic->sectors_per_block - 1)=
))) {
> +		memcpy(ic->sb, ic->sb_copy, sizeof(struct superblock));
> +		DMERR("Corrupted superblock, recalc_sector is not aligned to block_siz=
e");
> +		dm_integrity_io_error(ic, "superblock check", -EINVAL);
> +		goto skip_writes;
> +	}
> +
>  	if (ic->mode =3D=3D 'R')
>  		goto skip_writes;

[Severity: High]
Can saved flags bypass this alignment check on ic->sb->recalc_sector?

If an existing device has SB_FLAG_RECALCULATING clear and an unaligned
recalc_sector on disk, opening it with the recalculate option causes
dm_integrity_ctr() to set SB_FLAG_RECALCULATING and zero recalc_sector in
memory only.

In dm_integrity_resume(), SB_FLAG_RECALCULATING is saved in flags before
sync_rw_sb(ic, REQ_OP_READ) reloads the on-disk superblock.  Because the
flag is clear on disk, this check is skipped and flags is immediately merged
back in:

drivers/md/dm-integrity.c:dm_integrity_resume() {
    ...
	if ((ic->sb->flags & flags) !=3D flags) {
		ic->sb->flags |=3D flags;
		r =3D sync_rw_sb(ic, REQ_OP_WRITE | REQ_FUA);
    ...
}

That persists SB_FLAG_RECALCULATING with the unaligned recalc_sector to
disk, and integrity_recalc() -> add_new_range() then hits BUG_ON().
Checking (ic->sb->flags | flags) here would catch this case as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044144.492-=
1-luob87709@gmail.com?part=3D1
