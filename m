Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654758;
	b=1xgQY7G4GNWYY+U3N1npzQpgWVqHCUyX/vXJNqYhee91cIuDOauGGekHrdtRIcDRLtPO
	 gTWoBsCuq2eQ3A9FV+EnPuFsdxO3Avzvr75UJvDBgKI2Gi/5+g77CoW48jBfHAunCm4L6
	 rp8cfSS7HH5NjTMHp7oczwZKBilukIFvWE66Jbcy84KKW2dVSJEZBkWdWWb5PQVa52/6i
	 9ByOuFUT1D1TbbSgAMA7ddc1Ep6BO4fPqD5DwAUvQpoSTOAFYRiHaKB6Kk0eTHsLX8NzS
	 IUJrb3aetVY/tVyDcjORkEcbXSE30Ia0duexDeomA6qMUvQpRI75wAsnscPeKbBRGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=BPKgSjvR+ViSY6AdDIuaLLCBu9Fj50aL8nzs4oV42Rc=;
	b=JMgdxczo3psnjvipC4A8dnMWBBjXRBFfc3EIo9TjI15HIzqmXE/1T0jGePZLXWn5KpMh
	 vxbr1co60y5vuVYWFeYu3bFGlc+4dk6tLfzTMRjLZWxtYHlcJeTNYQyBKn9hwg9GubA4C
	 Z7ZR107NpfdUfwHCpjwNSMV/lfEM/zAFHlB+l1nTXry5G/qzBclKoadwGNAFRjE2OhdM3
	 S9TwTxcuCywuMtpd1r0NQizKia7U3iaODAVYbv0h6DSbHqKg5osgdAWFU+xkP/AjHk5wb
	 WNIwWuzd/Ncx1ceGEnArTFQBsCsge2Kor00iL9ZPq8popoxrrOvRj0T7p41wBsWoTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dw85kOI5;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C337606A31F
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 14:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C337606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dw85kOI5
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so1902261f8f.3
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 06:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796654756; x=1797259556; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BPKgSjvR+ViSY6AdDIuaLLCBu9Fj50aL8nzs4oV42Rc=;
        b=Dw85kOI5V2NlQHt9uR5KcFME4lJgLMRgeaayQMtcV9aXuTI/6FyN+Zmx2eUrBb1lga
         sK8r5To2Kpj/MC/0h+sB3brTjFTAHz8iXaWh+rZNtHpNokrDzcfcwkINQPBX06NMttZY
         4HRrzlmir6Kr647NJIepg2dSWVCeNEs0yLwpfQzVs6xE1l7gcSAfWxiPmzoQwKKLqnfM
         LbAktaoGNifflBvDCzBC/cLodyqgdUjAjE5NrF8BCcobmAmfpbv71J0gXZwibEipT2zc
         Axssl7RrF+KcBaNhJ5KQqKQJ5M96lQwf8QHrVgjz8Pji2xjXnUqSZkN5jnAN9X/KWP2f
         Vblw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654756; x=1797259556;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BPKgSjvR+ViSY6AdDIuaLLCBu9Fj50aL8nzs4oV42Rc=;
        b=pLKal58+MNHz0yDIvtLro0Q7uBUEBDv14Cqe2R6mG0n9dKoje7yHebDWIRFP25P5UN
         55tFmvTAc/n6z3pWOidjRv3WkWQCXQHHaL4BnkJIvkgsSX2qc9+MPur8WoDA2TljCFPs
         EbkiwAn4JMd1UOTdS72qt628SJnY6m8qjcphSn9XVoYkXCKjNKhQnKHSd4mGPcKPZP3A
         vznpdbJT1l+pHANg/h3dOzFAetTD8CApoLjuoRsSbb7AzyNjPTALH1DEtsLTMwbKrFIJ
         uDyQ0CvRSEY2Tig0ro24bF5pWmZtkcK472jY/iiwr//Ff6/LB/FG9wS7wA6n7n4/zQ8p
         amgQ==
X-Forwarded-Encrypted: i=1; AL+hErFuDXXa9kzLZtK9W63YeQqLLFwwG4yR3a3ZdQNtLhbUmdxUS3FZyu9ZGyJ6YBQ2gSBiQRje9YMO9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHxfxKzmmUAtvIY35b7BQH2vW+i3TMvEbVT6r2IwRfDQP1kzkH0
	WA2tAiyJS3+fBZCcuUcKtuD1V51U2S6y0zRpJImofukrlpR07X5PVY+/nDE1W+85qEA=
X-Gm-Gg: AZFdTZf6ZyLMDACRIDuvJrSkEZdRIBty1VVJnJ57fbYagnclGUG1l3X+NuEubwPGCTo
	nFgsnIjCBq+R3sUrHS1UER97v85nG9fSY0xnkRfeZFWx2U7ZEMx+hMD3CVUHN1Tm6Wsa7IMj8C+
	J+CNzOPoHQ3JvvXD2TOQryLTB9UVij3JWbcjCrau+yApMA+BVl0zyN/e7wXnc/pFg3SDdkmXqNT
	oTF22GVMNiaE+rzs3+D9SFKcfBc9AYGt21f8Jn2+YoqCloyJJ74MbowZtSxaSnIMbiH9l9JG4mo
	4GjRqqnEF9FBMD+SotTsJIMefb+ulOPhEeVU8r8b+pgD8gu1DXMVSyt0X3du9535saT53r4QUq7
	LRruo8UBn4U3NcnP5zNOVjZYDiQIWPpVh/fEqDcCq+LP+QhFaF9geLdiRU7wmxohXpy5S5/dKfV
	5s5VmrFrryA5JhLsulXJZric70HRV23IfyjbGAaNYf8xsNEU/uQz+jcS5VeA+26vStFUzRpHhdr
	kbLPJUIzsXKTYdYm5t79T3fmYlVQ56QOI/kmwkCPw9xk0+Ue/e+H/xL/kP4uK/gLMAN0VpkC6Od
	lAdDZ60bxxDmKVnvidnZqTgNu80Mc9zcc990shsD6s4lbTV1x8705v6guGN2Qb09xO3cidTIXoc
	NBwcStN4k+eoCq9rTPnLklyrSfXL4Hr3IqyHuj0AWzxbAevcd0j0Lc/bwDktjp92g6CD6hpXncZ
	E=
X-Received: by 2002:a05:6000:2484:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4d1e9936cf4mr19757886f8f.26.1796654756231;
        Mon, 07 Dec 2026 06:45:56 -0800 (PST)
Received: from p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm24344333f8f.0.2026.12.07.06.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:45:55 -0800 (PST)
Message-ID: <5e2b65219a902997409b2f67e9ff946996ec90d8.camel@suse.com>
Subject: Re: [PATCH 4/4] multipathd: add commands to wait for reconfigures
 to complete
From: Martin Wilck <martin.wilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, device-mapper
 development <dm-devel@lists.linux.dev>
Date: Mon, 07 Dec 2026 15:45:55 +0100
In-Reply-To: <aw3I3OICdpsGFEyL@redhat.com>
References: <20261126052434.725762-1-bmarzins@redhat.com>
	 <20261126052434.725762-5-bmarzins@redhat.com>
	 <179569332053.310906.14178249137263551915.b4-review@b4>
	 <aw3I3OICdpsGFEyL@redhat.com>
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

On Mon, 2026-11-30 at 14:05 -0500, Benjamin Marzinski wrote:
> On Thu, Nov 26, 2026 at 12:42:00PM +0100, Martin Wilck wrote:
> > > Add the "reconfigure wait" and "reconfigure all wait" multipathd
> > > commands. These work just like the non-wait options, but they do
> > > not
> > > return until there are no more scheduled reconfigures.
> > >=20
> > > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> > >=20
> > > diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
> > > index 2027c3a..6064751 100644
> > > --- a/multipathd/callbacks.c
> > > +++ b/multipathd/callbacks.c
> > > @@ -44,6 +44,9 @@ void init_handler_callbacks(void)
> > > =C2=A0=09set_unlocked_handler_callback(VRB_RECONFIGURE,
> > > HANDLER(cli_reconfigure));
> > > =C2=A0=09set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_ALL,
> > > =C2=A0=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > HANDLER(cli_reconfigure_all));
> > > +=09set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_WAIT,
> > > HANDLER(cli_reconfigure_wait));
> > > +=09set_unlocked_handler_callback(VRB_RECONFIGURE | Q1_ALL |
> > > Q2_WAIT,
> > > +=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > HANDLER(cli_reconfigure_all_wait));
> > > =C2=A0=09set_handler_callback(VRB_SUSPEND | Q1_MAP,
> > > HANDLER(cli_suspend));
> > > =C2=A0=09set_handler_callback(VRB_RESUME | Q1_MAP,
> > > HANDLER(cli_resume));
> > > =C2=A0=09set_handler_callback(VRB_RESIZE | Q1_MAP,
> > > HANDLER(cli_resize));
> > > diff --git a/multipathd/cli.c b/multipathd/cli.c
> > > index 0d679c8..25dce4e 100644
> > > --- a/multipathd/cli.c
> > > +++ b/multipathd/cli.c
> > > @@ -228,6 +228,7 @@ load_keys (void)
> > > =C2=A0=09r +=3D add_key(keys, "setprhold", VRB_SETPRHOLD, 0);
> > > =C2=A0=09r +=3D add_key(keys, "unsetprhold", VRB_UNSETPRHOLD, 0);
> > > =C2=A0=09r +=3D add_key(keys, "pathlist", KEY_PATHLIST, 1);
> > > +=09r +=3D add_key(keys, "wait", KEY_WAIT, 0);
> > > =C2=A0
> > > =C2=A0=09if (r) {
> > > =C2=A0=09=09free_keys(keys);
> > > diff --git a/multipathd/cli.h b/multipathd/cli.h
> > > index 6d599ca..1c6c42e 100644
> > > --- a/multipathd/cli.h
> > > +++ b/multipathd/cli.h
> > > @@ -64,6 +64,7 @@ enum {
> > > =C2=A0=09KEY_GROUP=09=09=3D 82,
> > > =C2=A0=09KEY_KEY=09=09=09=3D 83,
> > > =C2=A0=09KEY_PATHLIST=09=09=3D 84,
> > > +=09KEY_WAIT=09=09=3D 85,
> > > =C2=A0};
> > > =C2=A0
> > > =C2=A0/*
> > > @@ -85,6 +86,7 @@ enum {
> > > =C2=A0=09Q1_ALL=09=09=09=3D KEY_ALL << 8,
> > > =C2=A0=09Q1_DAEMON=09=09=3D KEY_DAEMON << 8,
> > > =C2=A0=09Q1_STATUS=09=09=3D KEY_STATUS << 8,
> > > +=09Q1_WAIT=09=09=09=3D KEY_WAIT << 8,
> > > =C2=A0
> > > =C2=A0=09/* byte 2: qualifier 2 */
> > > =C2=A0=09Q2_FMT=09=09=09=3D KEY_FMT << 16,
> > > @@ -97,6 +99,7 @@ enum {
> > > =C2=A0=09Q2_GROUP=09=09=3D KEY_GROUP << 16,
> > > =C2=A0=09Q2_KEY=09=09=09=3D KEY_KEY << 16,
> > > =C2=A0=09Q2_PATHLIST=09=09=3D KEY_PATHLIST << 16,
> > > +=09Q2_WAIT=09=09=09=3D KEY_WAIT << 16,
> > > =C2=A0
> > > =C2=A0=09/* byte 3: qualifier 3 */
> > > =C2=A0=09Q3_FMT=09=09=09=3D KEY_FMT << 24,
> > > diff --git a/multipathd/cli_handlers.c
> > > b/multipathd/cli_handlers.c
> > > index e5c43bd..86f050a 100644
> > > --- a/multipathd/cli_handlers.c
> > > +++ b/multipathd/cli_handlers.c
> > > @@ -1021,7 +1021,7 @@ static int cli_reconfigure(void *v, struct
> > > strbuf *reply,
> > > =C2=A0{
> > > =C2=A0=09condlog(2, "reconfigure (operator)");
> > > =C2=A0
> > > -=09schedule_reconfigure(FORCE_RELOAD_WEAK);
> > > +=09schedule_reconfigure(FORCE_RELOAD_WEAK, NULL);
> > > =C2=A0=09return 0;
> > > =C2=A0}
> > > =C2=A0
> > > @@ -1030,7 +1030,25 @@ int cli_reconfigure_all(void *v, struct
> > > strbuf *reply,
> > > =C2=A0{
> > > =C2=A0=09condlog(2, "reconfigure all (operator)");
> > > =C2=A0
> > > -=09schedule_reconfigure(FORCE_RELOAD_YES);
> > > +=09schedule_reconfigure(FORCE_RELOAD_YES, NULL);
> > > +=09return 0;
> > > +}
> > > +
> > > +static int cli_reconfigure_wait(void *v, struct strbuf *reply,
> > > +=09=09=09=09struct list_head *wait_node,
> > > void *data)
> > > +{
> > > +=09condlog(2, "reconfigure wait (operator)");
> > > +
> > > +=09schedule_reconfigure(FORCE_RELOAD_WEAK, wait_node);
> > > +=09return 0;
> > > +}
> > > +
> > > +static int cli_reconfigure_all_wait(void *v, struct strbuf
> > > *reply,
> > > +=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 struct list_head *wait_node,
> > > void *data)
> > > +{
> > > +=09condlog(2, "reconfigure all wait (operator)");
> > > +
> > > +=09schedule_reconfigure(FORCE_RELOAD_YES, wait_node);
> > > =C2=A0=09return 0;
> > > =C2=A0}
> > > =C2=A0
> > > diff --git a/multipathd/main.c b/multipathd/main.c
> > > index 1bb8eac..83773d9 100644
> > > --- a/multipathd/main.c
> > > +++ b/multipathd/main.c
> > > @@ -135,6 +135,8 @@ static enum daemon_status running_state =3D
> > > DAEMON_INIT;
> > > =C2=A0static bool delayed_reconfig;
> > > =C2=A0/* Don't access this variable without holding config_lock */
> > > =C2=A0static enum force_reload_types reconfigure_pending =3D
> > > FORCE_RELOAD_NONE;
> > > +/* Don't access this variable without holding config_lock */
> > > +LIST_HEAD(config_wait_list);
> >=20
> > I am unsure about the purpose of using config_lock for this list.
> > The uxlsnr side uses client_wait_lock, and knows nothing about
> > config_lock,
> > so it may manipulate elements of this list without taking
> > config_lock.
> > The list should be protected by client_wait_lock.
>=20
> The client_wait_lock is a fast lock for clients to grab to check if
> they
> have been woken up or to remove themselves from the list. The
> config_lock is to make sure that scheduling the reconfigure and
> adding
> the wait_node to the config_wait_list are atomic, so there isn't a
> race
> between adding a waiter for a reconfigure and completing the
> reconfigure. Otherwise, you could have the following race:
>=20
> 1. The uxlsnr thread calls schedule_reconfigure() and schedules a
> =C2=A0=C2=A0 reconfigure
>=20
> 2. The main thread child() does the reconfigure
>=20
> 3. The main thread child() removes all waiters from its list.
>=20
> 4. The uxlsnr thread schedule_reconfigure() adds the waiter to the
> list.
>=20
> 5. The client's wait_node remains on the config_wait_list, even
> though
> =C2=A0=C2=A0 there is no pending reconfigure.
>=20
> You need to make sure that scheduling the reconfigure and adding the
> wait_node to the list happen under the same lock, otherwise the
> reconfigure and wakeup could happen in between them and the client
> could
> never get woken up.
>=20
> In theory, you could skip the client_wait_lock completely, and (in
> this
> case) use the config_lock for all the synchronization. But it won't
> always be the config_lock that you need to synchronize things. For
> wating on per-device events, you might have to hold the vecs lock to
> make sure that device isn't removed while you are adding the
> wait_node
> to the per-path wait list. We don't want to have to grab the vecs
> lock
> just to check if client has been woken up. So, there is a
> client_wait_lock that should almost never be under contention, to
> grab
> for simple list checking and manipulation.
>=20
> There is also another potential race if you don't check
> reconfigure_pending and wake up the waiters atomically. A
> schedule_reconfigure could come in after child() checks
> reconfigure_pending
> post reconfigure(), but before it calls wakeup_event_waiter(). Then a
> waiter would get woken up, without having waited for the reconfigure
> it
> scheduled.
>=20
> However, this issue can get cleaned up if we don't do my too-fancy
> lockless check. If we always check c->wait_node under a lock, then
> it's
> safe to modify it in the child() thread. In that case, while we're
> holding the config lock before the reconfigure call, where we set
> reconfigure_pending to FORCE_RELOAD_NONE, we can also use
> list_splice_tail_init() to move config_wait_list to a temporary list.
> Then we just wake up that temporary list after calling reconfigure.
> This
> means that waiters just wait for the first reconfigure that happens
> after they call a waiting reconfigure function, instead of waiting
> till
> there are no outstanding reconfigures.
>=20
> Calling list_splice_tail_init() on a config_wait_list will change the
> value of the tail wait_node's next pointer. It's possible that my
> too-fancy lockless read could see a torn write that just happened to
> make it look like wait_node->next it was pointing to wait_node,
> causing
> list_empty() to return true.

Sounds reasonable.

Regards
Martin


--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
