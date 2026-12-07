Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654449;
	b=qBjIfHwXxt6KcBEuF28QENEJ8awGj/QSQf4iVC8IODL1IPGSdNpbeR0xxcoEUe2CsiMe
	 f23+ykSPncNfVglidgbaY27ItdAP2XOyELhwg7cWXD+QgKJjLwbiV0re1p35XGQsTkkrw
	 0Fy/xm9j2VZZU65+MTS/4Iy12KyyCIqQQgppVjPu23kFN7q7OhnEYsBrV3g4lT6N8LZCt
	 uTjV9p3KYHLsleDEIDupdXMnbnC3VggBHQDceu/4pv7NchnemXiheJxas1MbDlx8UulS2
	 0Pyv7Gv4nhzj8W6eywxnSsx/RzYww+g+tCv7KGrbCllIQTgQmwjrVsBXPUBI+3rFUGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=SdVzmPzdosLlinXgJfNEvRo6yIyw5tnW55hsQ13RxIA=;
	b=kkP1AvASZtaDCoZStcTVuuBPiGkKSKpgxlyUAtVrpD80CcjLpXctmh2am93CNcB/Ypl4
	 YE714rXBdt+3f7dyHhSKmbshHe0KFj2tqo4SYDeZLEsFtvmrwTmXRrpl5fDyDE7HvHffx
	 zp7Xzf7e549WpO6+KgxVdqwKZ1xXahA3H+UKjn4i//we96O+ssSQmwZcEGaYHt+0lFSLV
	 55ev+Fo0k/ar1+Ep+qK8xPii/UFxJLbCrYnU27z39N2T37QV14lHXjXCARRasAZ9LYzUh
	 AXz1MycISu+p3Ou8+cuXNbmeR+oQoH62c0GiKgWDps6qmO6udMsdlV/JgU0wMxGY/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RWYGCsZ8;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F417606A687
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F417606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RWYGCsZ8
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so23123475e9.2
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654448; x=1797259248; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SdVzmPzdosLlinXgJfNEvRo6yIyw5tnW55hsQ13RxIA=;
        b=RWYGCsZ8umX8jj5wvs3KWG0hzGQjUqyMgf6LS5J1g972xAHnGxZecxLOjcNmCmK5Mt
         gNT2vLWHOXwbV2rWSgbZBnv+gizN9QdKY7SukH7VoUTbpMWyNFTmS8dIfzX4uh+ccazp
         w+HdvpdvC7+YRCMGuOtytYQrB69EvY0xcQ+c3lNDZy7wsPTMurt5efm92EA1RoFpQUzT
         7x2YsIYPCl9hYLbU16mIpIAwp7w5ABxEsqv15vkh6cMiJpdfRYBTeFsQ8aLDVniyOhHY
         htTNFS7hwmA9NCzV3qweCOPJ1XL25W96PUn4qpazg59mOTYEh820cn3b0uBIkI3a04l2
         IsFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654448; x=1797259248;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SdVzmPzdosLlinXgJfNEvRo6yIyw5tnW55hsQ13RxIA=;
        b=VUHw8TAtlCV8xl/0yneUUGxpYBrOsw/8yxHagZ5jQ1SfrKHdjhuF6S2AE7lZeCSNDe
         3tiQpcYqbEsYIai/+8KlYXXcHQEyBosD5K3OZ34JW4BjIyLo1ObV5G7NU38CyvDgsw8i
         gIoFus95jvJZh0h8vEeMAQXunOjK5CJyug2L4kGJPwZ5qhsha68VQ6BRWx4nMJarafNY
         3VaeGQWWM0RVv2bCSfPVtia+t0xg8LCH6JWP+ZFx5vkuqW0nOVaetIlQ3T3F+YftdAsT
         X0ZQTU8OyJzBNGQa3O0TP+GO05fKoIgMAWtohB4nA/z9kij5fclX4v76yUaqsUyjbJD8
         pmog==
X-Forwarded-Encrypted: i=1; AL+hErFZsXEjd4B0Lpa0zox7O3E92I+THIsM9yDXYH1we9na0etGBiBnxgPHi/Jlwv6Pr4nhtCbR7cYapw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+JWThTpH3DzqzdnSVxnl44+f9MZTvjn0LX7cde0OUN2B5AfGPJ
	nd/8OqP5/1cuj5m9ICmdj/WEGyo7wXbJpC1djHxg8tv+GG4upy2YLZWEEDdoIPajNmfV6HuAnRu
	tgCDSfCs=
X-Gm-Gg: AZFdTZeDsGy/bCSXTRVX0/rfQ5igddIJ3S9h8pDH73U09AWs3rd06SwlCZlFb0pPsfU
	p9ot1OcUVFAwUiCn8W7x6TIsRVFwGyOig0tHI0QBi0Aq/J5Srty/zdM7zX+4OD+V1q6kv9Duu+q
	EBtSzAppXA+NJ9GqylAQYgQdtVKixdkVGTZOXr7mpOLuZsmnimV05GaXljvXXX2jXNxV9Z8zGYC
	WIOiyzkCBGNVEatV+QRl756mlCN990KU7vuaokhp8YvzbPNxEsTHftMwzE66KxbQPbdmidv49g9
	lI294+ZD7J+b54jKED9laqw3Kx2t2fOo53/SG2vlhklir489ypOeJ0eAwUieN42pbPB2Ptd5Nez
	ZGCj3vkKxA+5EP17FP+Qsu+MK91/WHD/hObqWzrLk3bbgtZ0DU01aitma3DNgwmct/yRcKmWDhC
	znRo3bbME1iQp7XZJ5IO95xPhUHYvNSsN1OXlkNWaNWFVNKWX8xE8vhWFKWLVrCxsTMIJoliRd3
	bVJ2B6yv+UOHq8yu5XhgfzGuiJVZ8mDW1kLIVku3TSzUoOaUWt+ubPzxAlHeRwrBKvNMRfjVECu
	sha5pADobRv1OoiPta6XRNwOWAG8M00VLKodzn76/uypc9fBIh1+Gm/v4qTqTKOOLQEPgYcQTcr
	R2gJu+nW47goYPiJHAbtBWsDqAvpQrFI7AsudpkRvGNjEdtSVEvEMiEJ+v6T5bXylYNHmmJMxbo
	om
X-Received: by 2002:a05:600c:4514:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bbeb8d3720mr228326395e9.21.1796654447420;
        Mon, 07 Dec 2026 06:40:47 -0800 (PST)
Received: from p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm330665925e9.14.2026.12.07.06.40.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:40:47 -0800 (PST)
Message-ID: <80de57aadab3355a3003283e50234f8371358e49.camel@suse.com>
Subject: Re: [PATCH 2/4] multipathd: add infrastructure for uxlsnr waiting
 on events
From: Martin Wilck <martin.wilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, device-mapper
 development <dm-devel@lists.linux.dev>
Date: Mon, 07 Dec 2026 15:40:46 +0100
In-Reply-To: <aw2qaMZPG0gSeI8t@redhat.com>
References: <20261126052434.725762-1-bmarzins@redhat.com>
	 <20261126052434.725762-3-bmarzins@redhat.com>
	 <179569332052.310906.11503714620320054070.b4-review@b4>
	 <aw2qaMZPG0gSeI8t@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-11-30 at 11:55 -0500, Benjamin Marzinski wrote:
> On Thu, Nov 26, 2026 at 12:42:00PM +0100, Martin Wilck wrote:
> > > There are multiple things that can happen to multipathd and the
> > > devices it tracks, that multipathd only finishes handling later.
> > > User
> > > programs may need to wait for these changes to complete before
> > > continuing.
> > >=20
> > > This commit add the architecture for waiting for events to occur.
> > > A
> > > future patch will add the ability to actually register these wait
> > > events. uxlnsr clients waiting for events will put themselves on
> > > a wait
> > > list with wait_for_event(). If they exit early, they will take
> > > themselves off with stop_waiting_for_event(). When the event
> > > occurs, the
> > > thread processing the event will call wakeup_event_waiter() to
> > > remove
> > > all clients from that wait list, and send a wakeup to the uslsnr
> > > thread.
> > > This works via an eventfd, using the same code as idle_fd
> > > currently
> > > does. Waiting clients check if their event has occured by
> > > checking if
> > > they are still on a wait list.
> > >=20
> > > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> > >=20
> > > diff --git a/multipathd/main.c b/multipathd/main.c
> > > index 9bce4d6..1bb8eac 100644
> > > --- a/multipathd/main.c
> > > +++ b/multipathd/main.c
> > > @@ -2009,6 +2009,12 @@ uxlsnrloop (void * ap)
> > > =C2=A0=09=09goto out_sock;
> > > =C2=A0=09}
> > > =C2=A0
> > > +=09if (init_wait_fd() < 0) {
> > > +=09=09condlog(1, "Failed to open wait_fd: %m");
> > > +=09=09exit_daemon();
> > > +=09=09goto out_sock;
> > > +=09}
> > > +
> > > =C2=A0=09/* Tell main thread that thread has started */
> > > =C2=A0=09post_config_state(DAEMON_CONFIGURE);
> > > =C2=A0
> > > @@ -3917,6 +3923,7 @@ static void cleanup_child(void)
> > > =C2=A0=09cleanup_threads();
> > > =C2=A0=09cleanup_vecs();
> > > =C2=A0=09cleanup_bindings();
> > > +=09cleanup_wait_fd();
> > > =C2=A0=09if (poll_dmevents)
> > > =C2=A0=09=09cleanup_dmevent_waiter();
> > > =C2=A0
> > > diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
> > > index e92784e..0930691 100644
> > > --- a/multipathd/uxlsnr.c
> > > +++ b/multipathd/uxlsnr.c
> > > @@ -49,11 +49,13 @@ enum {
> > > =C2=A0=09CLT_PARSE,
> > > =C2=A0=09CLT_LOCKED_WORK,
> > > =C2=A0=09CLT_WORK,
> > > +=09CLT_WAIT,
> > > =C2=A0=09CLT_SEND,
> > > =C2=A0};
> > > =C2=A0
> > > =C2=A0struct client {
> > > =C2=A0=09struct list_head node;
> > > +=09struct list_head wait_node; /* for clients waiting on an
> > > event */
> > > =C2=A0=09struct timespec expires;
> > > =C2=A0=09int state;
> > > =C2=A0=09int fd;
> > > @@ -73,9 +75,13 @@ enum {
> > > =C2=A0=09POLLFD_UX2,
> > > =C2=A0=09POLLFD_NOTIFY,
> > > =C2=A0=09POLLFD_IDLE,
> > > +=09POLLFD_WAIT,
> > > =C2=A0=09POLLFDS_BASE,
> > > =C2=A0};
> > > =C2=A0
> > > +/* Add a new revents value to signal that a waiter wakeup event
> > > occurred */
> > > +#define POLLWAIT 0x10000
> > > +
> > > =C2=A0#define POLLFD_CHUNK (4096 / sizeof(struct pollfd))
> > > =C2=A0/* Minimum number of pollfds to reserve for clients */
> > > =C2=A0#define MIN_POLLS (POLLFD_CHUNK - POLLFDS_BASE)
> > > @@ -99,6 +105,8 @@ static LIST_HEAD(clients);
> > > =C2=A0static struct pollfd *polls;
> > > =C2=A0static int notify_fd =3D -1;
> > > =C2=A0static int idle_fd =3D -1;
> > > +static int wait_fd =3D -1;
> > > +static pthread_mutex_t client_wait_lock =3D
> > > PTHREAD_MUTEX_INITIALIZER;
> > > =C2=A0static bool clients_need_lock =3D false;
> > > =C2=A0
> > > =C2=A0static bool _socket_client_is_root(int fd)
> > > @@ -116,6 +124,8 @@ static bool _socket_client_is_root(int fd)
> > > =C2=A0=09return false;
> > > =C2=A0}
> > > =C2=A0
> > > +static void stop_waiting_for_event(struct client *c);
> > > +
> > > =C2=A0/*
> > > =C2=A0 * kill off a dead client
> > > =C2=A0 */
> > > @@ -123,6 +133,7 @@ static void dead_client(struct client *c)
> > > =C2=A0{
> > > =C2=A0=09int fd =3D c->fd;
> > > =C2=A0=09list_del_init(&c->node);
> > > +=09stop_waiting_for_event(c);
> > > =C2=A0=09c->fd =3D -1;
> > > =C2=A0=09reset_strbuf(&c->reply);
> > > =C2=A0=09if (c->cmdvec)
> > > @@ -152,6 +163,7 @@ static void new_client(int ux_sock, int
> > > non_root_clients)
> > > =C2=A0=09=09return;
> > > =C2=A0=09}
> > > =C2=A0=09INIT_LIST_HEAD(&c->node);
> > > +=09INIT_LIST_HEAD(&c->wait_node);
> > > =C2=A0=09c->fd =3D fd;
> > > =C2=A0=09c->state =3D CLT_RECV;
> > > =C2=A0=09c->is_root =3D _socket_client_is_root(c->fd);
> > > @@ -384,6 +396,21 @@ static int execute_handler(struct client *c,
> > > struct vectors *vecs)
> > > =C2=A0=09return c->handler->fn(c->cmdvec, &c->reply, vecs);
> > > =C2=A0}
> > > =C2=A0
> > > +int init_wait_fd(void)
> > > +{
> > > +=09wait_fd =3D eventfd(0, EFD_NONBLOCK | EFD_CLOEXEC);
> > > +
> > > +=09if (wait_fd < 0)
> > > +=09=09return -1;
> > > +=09return 0;
> > > +}
> > > +
> > > +void cleanup_wait_fd(void)
> > > +{
> > > +=09if (wait_fd >=3D 0)
> > > +=09=09close(wait_fd);
> >=20
> > Nit: set wait_fd =3D -1 after closing.
>=20
> Sure.
> =C2=A0
> > > +}
> > > +
> > > =C2=A0static void wakeup_listener(int event_fd)
> > > =C2=A0{
> > > =C2=A0=09uint64_t one =3D 1;
> > > @@ -397,6 +424,55 @@ static void wakeup_idle_listener(void)
> > > =C2=A0=09wakeup_listener(idle_fd);
> > > =C2=A0}
> > > =C2=A0
> > > +void wait_for_event(struct list_head *wait_node, struct
> > > list_head *wait_list)
> > > +{
> > > +=09pthread_mutex_lock(&client_wait_lock);
> > > +=09list_add(wait_node, wait_list);
> > > +=09pthread_mutex_unlock(&client_wait_lock);
> > > +}
> > > +
> > > +void wakeup_event_waiter(struct list_head *wait_list)
> > > +{
> > > +=09bool have_waiter =3D false;
> > > +
> > > +=09pthread_mutex_lock(&client_wait_lock);
> > > +=09while (list_pop(wait_list))
> > > +=09=09have_waiter =3D true;
> > > +=09pthread_mutex_unlock(&client_wait_lock);
> > > +=09if (have_waiter)
> > > +=09=09wakeup_listener(wait_fd);
> > > +}
> >=20
> > This function "wakes up" all waiters, even though the waiters may
> > be waiting
> > for different conditions to come true.
>=20
> The way this is supposed to work is that there will be a list per
> event
> that a client could wait on. For removing paths, for instance, there
> will be a new per-path list_head (well, basically. There is extra
> issues
> I want to deal with in the wait on addition and wait on remove code,
> which I'm still working on). Multiple clients could be waiting for a
> reconfigure or a device to get removed, and we want all of them
> woken.
> But there shouldn't be clients on a list who aren't waiting for that
> specific event.=20

So for every class of event, there will be a separate queue, and also a
separate eventfd? I am fine with that.

> > > +
> > > +/* must only be called by uxlsnr_thr */
> > > +static void stop_waiting_for_event(struct client *c)
> > > +{
> > > +=09/*
> > > +=09 * As long as clients will only be added to wait lists
> > > by uxlsnr_thr
> > > +=09 * and only removed with list_del_init(), it is safe to
> > > check if
> > > +=09 * wait_node is empty without holding client_wait_lock.
> > > uxlsnr_thr
> > > +=09 * can't miss a client being added to the list, since a
> > > process is
> > > +=09 * guaranteed to see all memory changes it did. It can
> > > miss a client
> > > +=09 * being removed from the list or see a torn write from
> > > a concurrent
> > > +=09 * removal, but this will just cause it to unnecessarily
> > > grab the lock
> > > +=09 * and redo the removal.
> > > +=09 */
> > > +=09if (!list_empty(&c->wait_node)) {
> >=20
> > Tbh, I don't like this super-smart optimization. I would prefer
> > just taking
> > the lock. If we find this to hurt performance, we could=C2=A0 change th=
e
> > implementation to RCU.
>=20
> It just seems wrong to grab the lock every time any client exits.

You mean clients that never needed to wait, right, that makes sense.

> Would
> you be o.k. with having a special return value from the client
> handler
> functions to signal that the client needs to wait and a flag that
> clients can set when they get this return? Clients who haven't set
> the
> flag can skip the lock, just like with the current list empty code.
> Only
> the uxlsnr thread would set and check the flag, so there's no locking
> needed.

That sounds ok. I'd need to see the code.

Regards,
Martin

>=20
> > > +=09=09pthread_mutex_lock(&client_wait_lock);
> > > +=09=09list_del_init(&c->wait_node);
> > > +=09=09pthread_mutex_unlock(&client_wait_lock);
> > > +=09}
> > > +}
> > > +
> > > +static bool finished_waiting(struct client *c)
> > > +{
> > > +=09bool ret;
> > > +
> > > +=09pthread_mutex_lock(&client_wait_lock);
> > > +=09ret =3D list_empty(&c->wait_node);
> > > +=09pthread_mutex_unlock(&client_wait_lock);
> > > +=09return ret;
> > > +}
> >=20
> > wakeup_event_waiter() will remove the wait_node from the list,
> > regardless whether
> > the specific condition this thread is waiting for has come true. So
> > the client
> > may return prematurely.
>=20
> Like I said, clients will be on a list exclusively for the event they
> are waiting on. When the get removed, their event occurred.
>=20
> > > +
> > > =C2=A0static void drain_event_fd(int event_fd)
> > > =C2=A0{
> > > =C2=A0=09uint64_t val;
> > > @@ -466,8 +542,7 @@ enum {
> > > =C2=A0=09STM_BREAK,
> > > =C2=A0};
> > > =C2=A0
> > > -static int client_state_machine(struct client *c, struct vectors
> > > *vecs,
> > > -=09=09=09=09short revents)
> > > +static int client_state_machine(struct client *c, struct vectors
> > > *vecs, int revents)
> > > =C2=A0{
> > > =C2=A0=09ssize_t n;
> > > =C2=A0
> > > @@ -549,8 +624,15 @@ static int client_state_machine(struct
> > > client *c, struct vectors *vecs,
> > > =C2=A0=09=09=09check_for_locked_work(c);
> > > =C2=A0=09=09=09pthread_cleanup_pop(1);
> > > =C2=A0=09=09=09condlog(4, "%s: cli[%d] grabbed lock",
> > > __func__, c->fd);
> > > -=09=09=09set_client_state(c, CLT_SEND);
> > > -=09=09=09/* Wait for POLLOUT */
> > > +=09=09=09/*
> > > +=09=09=09 * This list_empty() is safe to test
> > > without a lock for
> > > +=09=09=09 * the same reason as in
> > > stop_waiting_for_event().
> > > +=09=09=09 */
> > > +=09=09=09if (!c->error && !list_empty(&c-
> > > >wait_node))
> >=20
> > See above about the lock optimization.
>=20
> We can avoid this with the client waiting flag as well. It might be
> over-optimizing but it's not a fancy lock-skipping optimization and
> I'd
> rather avoid grabbing a lock twice for every client, when almost none
> of
> them are going to need it. If your really against that, that's fine.
> We
> can just always check this under a lock.
>=20
> > > +=09=09=09=09set_client_state(c, CLT_WAIT);
> > > +=09=09=09else
> > > +=09=09=09=09set_client_state(c, CLT_SEND);
> > > +=09=09=09/* Wait for POLLOUT or POLLWAIT */
> > > =C2=A0=09=09=09return STM_BREAK;
> > > =C2=A0=09=09} else {
> > > =C2=A0=09=09=09condlog(4, "%s: cli[%d] waiting for
> > > lock", __func__, c->fd);
> > > @@ -559,8 +641,18 @@ static int client_state_machine(struct
> > > client *c, struct vectors *vecs,
> > > =C2=A0
> > > =C2=A0=09case CLT_WORK:
> > > =C2=A0=09=09c->error =3D execute_handler(c, vecs);
> > > -=09=09set_client_state(c, CLT_SEND);
> > > -=09=09/* Wait for POLLOUT */
> > > +=09=09if (!c->error && !list_empty(&c->wait_node))
> > > +=09=09=09set_client_state(c, CLT_WAIT);
> > > +=09=09else
> > > +=09=09=09set_client_state(c, CLT_SEND);
> > > +=09=09/* Wait for POLLOUT or POLLWAIT */
> > > +=09=09return STM_BREAK;
> > > +
> > > +=09case CLT_WAIT:
> > > +=09=09if (!(revents & POLLWAIT))
> > > +=09=09=09return STM_BREAK;
> > > +=09=09if (finished_waiting(c))
> > > +=09=09=09set_client_state(c, CLT_SEND);
> >=20
> > As noted above, any call to wakeup_event_waiter() will wake up this
> > client and
> > make finished_waiting() return true. This is fine as long we have
> > just a
> > single condition to wait for, but as soon as we use this mechanism
> > more
> > widely, we will need a way to check whether our wait condition is
> > actually
> > true and keep waiting otherwise, like __wait_event() in the kernel.
> >=20
> > Or am I overlooking something here?
>=20
> See above.
>=20
> -Ben
>=20
> >=20
> > --=20
> > Martin Wilck <mwilck@suse.com>

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
