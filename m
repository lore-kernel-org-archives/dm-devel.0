Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480585;
	b=zNk+hUlCFinDhT8xvGO7ZLpnd7oEftIJc3vY08wjVAPwa7yMha1kcLhmQDIpjKW9SAN1
	 ThtyHmNdNCMNmIh3Ll7RN8M6+QYvrZ1haZQmITfnkfnZfEplH2UxoGQpWkQEbCSnhjfHp
	 O+m+NdcxwZUKIgyyYA26op1R5KX5YkNUNTipOoLjm7avtnRpGGHXk2MoxDSsQoZzzyvi0
	 zl6CsVatHrk4aMbPGKMxIlwR1+ry3pgZJgBYbVluc8Zi9SP8iVpkwy6VbK8XD7cToraX7
	 eR4Zfigc1MhBZWryqesEHlvvXMqZTYnG6GoHWrw5hmDvEUsXULvpWepZCZPLP4hD7wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LITbnZDw8bFUk+eatVo7y3QfDykpHn2VrBiOXNERag8=;
	b=jvMAnzFdnaKYnCx4MPnfYdEAvpf7BAxwNI00aQbs7naLo8lU5735yURkQ4Vk64ZeDrgC
	 oE2AYOsnTvG2Y9lwFaMhpCO/Xyc2DBGOnA4+wYarupaGKiqoqcZOF7IbBQGJG7pgPXSKO
	 Q/zjQf17/NgqaCZ+Rq1FL8aTQBai9mOf1yv5gQEoB6JD56KisQtL/u9NEtDePoNF1MzWG
	 sOn4+YxRjau9Hoy44iRcV1sUzc7I2lV5HsFagWs2iBKpmT/49MyUM5wegT9WPmL+eDhDM
	 WiORI4/y/u/eou607qQsfSSbzPXlZN0195L7NlF9ECC7Ra+jSqD4Q7TQq7BXiaDHJog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XMbE/nYT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1393606A31D
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 04:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMbE/nYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F49A1F00936;
	Thu, 17 Dec 2026 04:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480584;
	bh=LITbnZDw8bFUk+eatVo7y3QfDykpHn2VrBiOXNERag8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMbE/nYTCqa4Eshmo9yzVm57m1AvF6/wtiDGhol9IkTCM+wdUBiiYlYXfo+VAu/V/
	 b/7egN1/tKZRwhn3XCzU+BL2P9H9X5VGhg5dka6RpAcJ71aBIQ93qwJ+duOlaCwpGm
	 lG13k2tdirHM/9nCPH7mOiIufOIedRhtPfAi+6ka1GdMGfg452kWfkEpFRN0PE43z5
	 4GbTWtPksW4FB9f5pvAjL7wk9LtuUsC2di47OmEuHXVXbNSP/voL8R0TfyH1fJw/4+
	 QRJ5Kp2YH6vMANZOD4G3Dp1+2wOC9tWNK686058alN8wFmV3vCfixfy/WIIiQkFXE8
	 alSWmC2MVh++A==
Message-ID: <sashiko-outbox-274451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-crypt: serialize key manipulation, table status, and
 suspend/resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261217035532.382-1-luob87709@gmail.com>
References: <20261217035532.382-1-luob87709@gmail.com>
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
Date: Thu, 17 Dec 2026 04:09:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dm-crypt: TOCTOU race between crypt_preresume() and
  crypt_resume()
- [Medium] dm-crypt: deadlock holding key_lock across GFP_KERNEL alloc
  and request_key()
--

commit 0337ac4354f933fb2ac56b21b0869d387bd23fe8
Author: Bin Luo <luob87709@gmail.com>

dm-crypt: serialize key manipulation, table status, and suspend/resume

This commit adds a per-target mutex (cc->key_lock) to serialize key
manipulation in crypt_message(), key formatting in
crypt_status(STATUSTYPE_TABLE), and suspend/resume flag updates in
crypt_postsuspend(), crypt_preresume(), and crypt_resume().

> diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
> index 010a720208031..35b814250e7d6 100644
> --- a/drivers/md/dm-crypt.c
> +++ b/drivers/md/dm-crypt.c

[ ... ]

> @@ -3637,26 +3643,33 @@ static void crypt_postsuspend(struct dm_target *t=
i)
>  {
>  	struct crypt_config *cc =3D ti->private;
> =20
> +	mutex_lock(&cc->key_lock);
>  	set_bit(DM_CRYPT_SUSPENDED, &cc->flags);
> +	mutex_unlock(&cc->key_lock);
>  }
> =20
>  static int crypt_preresume(struct dm_target *ti)
>  {
>  	struct crypt_config *cc =3D ti->private;
> +	int ret =3D 0;
> =20
> +	mutex_lock(&cc->key_lock);
>  	if (!test_bit(DM_CRYPT_KEY_VALID, &cc->flags)) {
>  		DMERR("aborting resume - crypt key is not set.");
> -		return -EAGAIN;
> +		ret =3D -EAGAIN;
>  	}
> +	mutex_unlock(&cc->key_lock);
> =20
> -	return 0;
> +	return ret;
>  }
> =20
>  static void crypt_resume(struct dm_target *ti)
>  {
>  	struct crypt_config *cc =3D ti->private;
> =20
> +	mutex_lock(&cc->key_lock);
>  	clear_bit(DM_CRYPT_SUSPENDED, &cc->flags);
> +	mutex_unlock(&cc->key_lock);
>  }

[Severity: Medium]
Can a concurrent key wipe still race between crypt_preresume() and
crypt_resume()?

dm_table_resume_targets() calls preresume() for every target in one loop
before calling resume() in a second loop, and target_message() runs under
only the live table SRCU read lock without md->suspend_lock.  Because
crypt_preresume() releases cc->key_lock while DM_CRYPT_SUSPENDED remains
set, crypt_message() can wipe the key in the gap:

CPU0 (dm_resume)                  CPU1 (target_message)
crypt_preresume()
  mutex_lock(&cc->key_lock)
  test_bit(DM_CRYPT_KEY_VALID)
  mutex_unlock(&cc->key_lock)
                                  crypt_message("key", "wipe")
                                    mutex_lock(&cc->key_lock)
                                    test_bit(DM_CRYPT_SUSPENDED) -> true
                                    crypt_wipe_key()
                                      clear_bit(DM_CRYPT_KEY_VALID)
                                      ...
                                    mutex_unlock(&cc->key_lock)
crypt_resume()
  mutex_lock(&cc->key_lock)
  clear_bit(DM_CRYPT_SUSPENDED)   <-- resumes with wiped key
  mutex_unlock(&cc->key_lock)

Because crypt_resume() returns void and unconditionally clears
DM_CRYPT_SUSPENDED, it cannot re-check DM_CRYPT_KEY_VALID or abort the
resume.  __dm_resume() then restarts live I/O with random wiped key bytes
in the cipher tfms, silently corrupting writes and returning corrupt data
on reads.

[ ... ]

> @@ -3673,7 +3686,9 @@ static int crypt_message(struct dm_target *ti, unsi=
gned int argc, char **argv,
>  		goto error;
> =20
>  	if (!strcasecmp(argv[0], "key")) {
> +		mutex_lock(&cc->key_lock);
>  		if (!test_bit(DM_CRYPT_SUSPENDED, &cc->flags)) {
> +			mutex_unlock(&cc->key_lock);
>  			DMWARN("not suspended during key manipulation.");
>  			return -EINVAL;
>  		}
> @@ -3681,22 +3696,30 @@ static int crypt_message(struct dm_target *ti, un=
signed int argc, char **argv,
>  			/* The key size may not be changed. */
>  			key_size =3D get_key_size(&argv[2]);
>  			if (key_size < 0 || cc->key_size !=3D key_size) {
> +				mutex_unlock(&cc->key_lock);
>  				memzero_explicit(argv[2], strlen(argv[2]));
>  				return -EINVAL;
>  			}
> =20
>  			ret =3D crypt_set_key(cc, argv[2]);

[Severity: Medium]
Can holding cc->key_lock across crypt_set_key() deadlock with dm_resume()
and crypt_status()?

When setting a keyring-backed key on a suspended dm-crypt device,
crypt_set_keyring_key() allocates with kstrdup(..., GFP_KERNEL) without
memalloc_noio_save().  Under memory pressure, direct reclaim can submit
I/O to the suspended dm-crypt device (such as encrypted swap or writeback),
which queues on md->deferred until dm_resume() calls dm_queue_flush():

CPU0 (target_message)             CPU1 (dm_resume)
crypt_message("key", "set", ...)
  mutex_lock(&cc->key_lock)
  crypt_set_key()
    crypt_set_keyring_key()
      kstrdup(..., GFP_KERNEL)
        direct reclaim -> I/O to
        suspended dm-crypt dev
        (queued on md->deferred)
                                  dm_resume()
                                    crypt_preresume()
                                      mutex_lock(&cc->key_lock)
                                      <-- deadlock (blocks dm_queue_flush)

crypt_set_keyring_key() also calls request_key() under cc->key_lock, which
can match an under-construction key and block uninterruptibly in
wait_for_key_construction(); if the userspace key helper queries
DM_TABLE_STATUS, crypt_status() deadlocks on cc->key_lock.

Performing the GFP_NOIO string copy and request_key() lookup before
acquiring cc->key_lock (and wrapping the locked section with
memalloc_noio_save() / memalloc_noio_restore()) would avoid both deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217035532.382-=
1-luob87709@gmail.com?part=3D1
