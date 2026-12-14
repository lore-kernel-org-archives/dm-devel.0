Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255198;
	b=LK4m3QXuFgRpB6HbqF2Sonm8xPiVp1lQu9DPsWCVldkTS8IYrhVnWoBKuPBXdjMH3sux
	 m2pCP0/Mm+AI0WsyPwFcSor0nAUgQL9c+oYHrof3R/WCfx2+Ei8RW9aIytyms/nd3GaLg
	 BQPLr1iPCxlRKvmKjqRrNW8LKDvZPbsAR0SXtvw7Kquz2u72o4gG/jdx6rDKJIQ/6kvnw
	 jahUWCop3DR9WYA+w4OJmHgtyc2IciVEZ+7+BZPLDThh4/ajIARndQFOzzNpgf+CroZfi
	 U/htRuCSkQeHaG04UOiyQX1FgBdjYz8PtPGSdkJ6ChHutYWbwEvjIWhlG5uyT5gjOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pwKvOS+aHmcBqHRoKnkPP3WQHv+1Y11dwPomH6ugV7o=;
	b=XXgCR9J1QP9tQeh1O/pQ4SESGxh4e7OjL1NacphSJSXohAOLtLS2foca6LAspf3BvcuD
	 myzGRW8q75W6TM/vUTTSrgl1GCTd/8u/eu5UJf4vBCKX/OTfIYQMsgFVmJR+oLGAJSizW
	 0XQJgnM1yOQU7pkxIiZdWyMDmg3lXqDCY50ohBF0Lgc6lDzicRTUYDNMvMDeqpfAOUIfu
	 28yFn6BSEAYU+i0SF+xFH4wfpFiQGwh/6hGrlQvfmB3XIrr7hiLbF7VIROtCnro1pXdG4
	 MHIpcQUhKkzrZKl7yz++VA90nBqDaD0uwFcMxUFga3ju+8K3NfRwphhDgirh+zy4bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwd9ySG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02591606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 13:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwd9ySG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569561F01563;
	Mon, 14 Dec 2026 13:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255197;
	bh=pwKvOS+aHmcBqHRoKnkPP3WQHv+1Y11dwPomH6ugV7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nwd9ySG2Oy93T4zvsQkEA1c+OKBPC2yrXW57W7yUALDzwXaoXXHHkug+IgSXLgdBA
	 wPhZDeVnukQinDrrp/po3KGPwNlepyAIYmtpkTxKN2APsB5TwxM4hrNjGjpHAmwtip
	 O3xte2Nyh8X2OJsZN9BaIsDEw3QiF7ss3vIS7mXIDaG/VcgQw8/dE5IaQtJyL4wuRh
	 01dYfDqN4B9VgyFxIQcpBhLDGSQ6O4naZzLF+n8dEH1Q6RRjdn3QkjhoXWbV4O4gqZ
	 vKnjT0jwMl8qwZFD1KuzN+czhKfSTc2qEtctXmaUycZlddetjMGAtnemHaHz2IduuL
	 CcQS5QTl58VmA==
Message-ID: <sashiko-outbox-268605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dm-bufio: share the buffer slab caches between clients
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Alasdair Kergon" <agk@redhat.com>, "Mike
 Snitzer" <snitzer@kernel.org>, "Mikulas Patocka" <mpatocka@redhat.com>, "Benjamin
 Marzinski" <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev
In-Reply-To: <20261214-feat-dm-bufio-slab-v1-1-2db259dd5789@linux.dev>
References: <20261214-feat-dm-bufio-slab-v1-1-2db259dd5789@linux.dev>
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
Date: Mon, 14 Dec 2026 13:33:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm-bufio: reclaim lock inversion in
  dm_bufio_get_buffer_slab()
--

commit ff9701706341cbf0ada32f99f79c39673b554fcc
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

dm-bufio: share the buffer slab caches between clients

This commit shares per-aux_size struct dm_buffer slab caches across all
dm-bufio clients instead of creating and destroying a cache per client,
freeing the shared caches on module unload.

> diff --git a/drivers/md/dm-bufio.c b/drivers/md/dm-bufio.c
> index 3b66cf1cb9319..64e811244cddb 100644
> --- a/drivers/md/dm-bufio.c
> +++ b/drivers/md/dm-bufio.c

[ ... ]

> @@ -2476,6 +2490,39 @@ static unsigned long dm_bufio_shrink_count(struct =
shrinker *shrink, struct shrin
>  	return count;
>  }
> =20
> +static struct kmem_cache *dm_bufio_get_buffer_slab(unsigned int aux_size)
> +{
> +	struct kmem_cache *cache =3D NULL;
> +	struct dm_bufio_slab *slab;
> +	char slab_name[32];
> +
> +	mutex_lock(&dm_bufio_clients_lock);
> +	list_for_each_entry(slab, &dm_bufio_slabs, list) {
> +		if (slab->aux_size =3D=3D aux_size) {
> +			cache =3D slab->cache;
> +			goto out;
> +		}
> +	}
> +
> +	slab =3D kmalloc_obj(*slab);
> +	if (!slab)
> +		goto out;
> +	snprintf(slab_name, sizeof(slab_name), "dm_bufio_buffer-%u", aux_size);
> +	slab->cache =3D kmem_cache_create(slab_name,
> +					sizeof(struct dm_buffer) + aux_size,
> +					0, SLAB_RECLAIM_ACCOUNT, NULL);

[Severity: Medium]
Can holding dm_bufio_clients_lock across GFP_KERNEL allocations here cause
a memory-reclaim lock inversion?

kmalloc_obj() and kmem_cache_create() both perform GFP_KERNEL allocations
that can enter direct reclaim.  Meanwhile, dm_bufio_wq is created with
WQ_MEM_RECLAIM and runs do_global_cleanup(), which takes
dm_bufio_clients_lock in check_watermarks() and evict_old().

CPU0                                dm_bufio_wq rescuer
dm_bufio_get_buffer_slab()
  mutex_lock(&dm_bufio_clients_lock)
  kmem_cache_create() (GFP_KERNEL)
    direct reclaim
      dm_bufio_shrink_scan()
        queue_work(dm_bufio_wq,
                   &c->shrink_work)
                                    do_global_cleanup()
                                      evict_old()
                                        mutex_lock(&dm_bufio_clients_lock)
                                          <-- stalls rescuer

Under severe memory pressure, if worker creation stalls and the single
dm_bufio_wq rescuer runs do_global_cleanup(), it blocks on
dm_bufio_clients_lock, stalling both buffer eviction and any
c->shrink_work items queued behind it while the lock holder reclaims.

Since dm_bufio_slabs is independent of dm_bufio_all_clients and
dm_bufio_client_count, protecting it with its own mutex would avoid the
reclaim dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-feat-dm-bu=
fio-slab-v1-1-2db259dd5789@linux.dev?part=3D1
