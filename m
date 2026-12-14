Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237834;
	b=L+yTcXEq6UgXGw9ofJU82mbyz5HDeCm+ay+ccRcIsbJCJKEYTzxqrHthZNA74FlEULjb
	 KuEGQP+M9ASmmoi8Hh0eufVvYSwvfMWBGpkHk/lsuijl6FJXZ/GOKHPsli0Vu2F4vLp+f
	 vRt+OaFftERwMVZmvDoB9wUId2Bldpi4a7QDMVpcB3Uecno8ArTfRw9A+P2nL46KP21pv
	 WjW58opEM8XMTmrDjlvObQKWP4yn8o5Ylj4eZbz5JRL/Tby5nziHaBeW3mQ3GU8dToMsh
	 fu3NylFSXKEPbuESXykCDdRBFpPap34i/yyDZghdzeyGFyuOYPVbBlVaQMvNBldy3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237834;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=8K6dxW6QydB96inb4itb/ScHifrWGYI1MC49mc3w588=;
	b=nmXiN9fVa+F1TSGt8ST6sr8du2wudHBbfHml/FBvlAXjCRJbQo8WiklUcHvMpbWL9x3p
	 nOSGAGrpiJKPeQUKjJKWx50NWIMWmJJamfLTYmoZvva+I+wliK18oSyZtp3S98AWapPlq
	 KXzvwK+TesNW8/lfHRrZ4CwIBVUa84r8sjIjLJesY2a0I2IpsnBjjsp5Qv5E3NfPKm59h
	 MUdLIKWYGpdERjQYnNJf3CdDvU5eM4nMhfcrgWhdpFBqWP7OGczcHlI4XKq4YjwSNP2nB
	 uT6065JhQdwMo5zkAkCTcleXmj7uWnZ2MgNg9Vqgcy1bsyZMb7qR/5hNIt8B7F1EFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=otzCMt1s;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TZ1nZo5H;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCAF606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 08:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=otzCMt1s;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=TZ1nZo5H
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A8B78222D0;
	Mon, 14 Dec 2026 08:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797237831; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8K6dxW6QydB96inb4itb/ScHifrWGYI1MC49mc3w588=;
	b=otzCMt1sjKxRkVM1EzdDqWukhJB8P6KOVv2m761vd+MPSwX5YROA+HtjRZ75H1W9QobGKC
	EYYEuSCZ01y+hAR3Z31VFE1+TAHoRaekA9kNrhavC/QjlX+94lfifvawv6SsY90iRj9Qq9
	/TZ6atqA1CecwecKKWHPUyXnaHNN5sQ=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797237830; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8K6dxW6QydB96inb4itb/ScHifrWGYI1MC49mc3w588=;
	b=TZ1nZo5HdjvQgDZnWut4JW5ow3SrE8HjfQqooIpoV/LaghS1JHRNswcGyMqNnEoF8uqxbt
	rR4jRB1dsY5CafV2CuXzFPMuyqyaJkEo4Gc7Gt82LVR9LFn2spGM5ArB20zic9Qtd27JCU
	y58iFrzcaVB4Ix+3pjUMbyMnpuda2Vw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4B6301344F;
	Mon, 14 Dec 2026 08:43:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kui3B0SsH2tqNAAAD6G6ig
	(envelope-from <mwilck@suse.com>); Mon, 14 Dec 2026 08:43:48 +0000
Message-ID: <936e688a8608b25af159771617382855629c9748.camel@suse.com>
Subject: Re: [PATCH v4 5/5] libmultipath: maybe_unmangle_wwid(): unmangle
 repeatedly
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Mon, 14 Dec 2026 09:43:47 +0100
In-Reply-To: <axzT4way8-o3h9Dz@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
	 <20261210225456.142668-6-mwilck@suse.com> <axzT4way8-o3h9Dz@redhat.com>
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
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,anthropic.com:email]
X-Spam-Score: -13.30
X-Spam-Flag: NO
X-Spam-Level: 

On Fri, 2026-12-11 at 23:56 -0500, Benjamin Marzinski wrote:
> On Thu, Dec 10, 2026 at 11:54:55PM +0100, Martin Wilck wrote:
> > libdm unmangles UUIDs when reading them from the kernel, and
> > rejects
> > UUIDs containing "\x5cx". Leaving \xHH sequences in the WWID thus
> > causes
> > mismatches between map and path WWIDs, or map creation failures.
> > Unmangle until no \xHH sequences are left. Every pass shortens the
> > string, so this terminates.
> >=20
> > With this change, all test cases in wwid-unmangle.c pass.
> >=20
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> > Signed-off-by: Martin Wilck <mwilck@suse.com>
> > ---
> > =C2=A0libmultipath/discovery.c | 38
> > ++++++++++++++++++++++++++++++++++++++
> > =C2=A0tests/wwid-unmangle.c=C2=A0=C2=A0=C2=A0 | 25 ++++++++++----------=
-----
> > =C2=A02 files changed, 48 insertions(+), 15 deletions(-)
> >=20
> > diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> > index 2d6e6c5..7aaf766 100644
> > --- a/libmultipath/discovery.c
> > +++ b/libmultipath/discovery.c
> > @@ -81,6 +81,30 @@ static char unmangled_char(int c)
> > =C2=A0=09return (c & 0x80) || isprint(c) ? c : '_';
> > =C2=A0}
> > =C2=A0
> > +/*
> > + * Decode all valid \xHH sequences in s, in place.
> > + * Returns the number of decoded sequences.
> > + */
> > +static int unmangle_in_place(char *s)
> > +{
> > +=09const char *src, *end =3D s + strlen(s);
> > +=09char *dst;
> > +=09int c, n =3D 0;
> > +
> > +=09for (src =3D dst =3D s; *src; src++, dst++) {
> > +=09=09c =3D parse_mangle_seq(src, end);
> > +=09=09if (c =3D=3D -1) {
> > +=09=09=09*dst =3D *src;
> > +=09=09=09continue;
> > +=09=09}
> > +=09=09*dst =3D unmangled_char(c);
> > +=09=09src +=3D 3;
> > +=09=09n++;
> > +=09}
> > +=09*dst =3D '\0';
> > +=09return n;
> > +}
> > +
> > =C2=A0size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char
> > *wwid)
> > =C2=A0{
> > =C2=A0=09char buf[WWID_SIZE], *dst;
> > @@ -153,6 +177,20 @@ repeat:
> > =C2=A0=09}
> > =C2=A0
> > =C2=A0=09*dst =3D '\0';
> > +
> > +=09/*
> > +=09 * The WWID may have been mangled more than once, e.g. if
> > the device's
> > +=09 * WWID contained a \xHH sequence, which sg_inq mangles to
> > \x5cxHH.
> > +=09 * Such sequences must be strictly avoided in WWIDs used
> > by multipathd,
> > +=09 * because libdm mangling/unmangling will modify them, and
> > because
> > +=09 * libdm rejects "\x5cx" right away. Therefore unmangle
> > until no \xHH
> > +=09 * sequences are left. This terminates, because every pass
> > shortens
> > +=09 * the string by at least 3 characters.
> > +=09 */
> > +=09if (!bad && !invalid && mangled)
> > +=09=09while (unmangle_in_place(buf) > 0)
> > +=09=09=09;
> > +
>=20
> If we do this, do we need to worry about this check above this, where
> we
> retry to deal with a wwid with invalid and mangled characters? Won't
> all the
> mangled characters be taken care of?

After running through the first loop with !keep_invalid, there should
be no invalid characters left in the WWID string itself. But they can
be "recreated" from '\xHH' sequences by the libdm "round-trip" when we
create maps.

The unmangle_in_place loop is for the case where we still have '\xHH'
sequences in the string. It can happen if the '\' itself was mangled.
The test cases in wwid-mangle.c that are fixed by patch 5/5 are
examples of such arguably weird "WWIDs".

Martin

>=20
> -Ben
>=20
> > =C2=A0=09/*
> > =C2=A0=09 * 1. If we found an invalid character, it can't be
> > mangled by udev,
> > =C2=A0=09 *=C2=A0=C2=A0=C2=A0 use original WWID.
> > diff --git a/tests/wwid-unmangle.c b/tests/wwid-unmangle.c
> > index da4b4c9..1ba3fd5 100644
> > --- a/tests/wwid-unmangle.c
> > +++ b/tests/wwid-unmangle.c
> > @@ -255,8 +255,6 @@ static void test_wwid_unmangle_05(void **state)
> > =C2=A0=09const char *const expected =3D "wwid with mangled space";
> > =C2=A0=09size_t res;
> > =C2=A0
> > -=09skip();
> > -
> > =C2=A0=09will_return_int(__wrap_check_wwids_file, 1);
> > =C2=A0=09will_return_int(__wrap_check_wwids_file, 1);
> > =C2=A0=09res =3D maybe_unmangle_wwid(wwid_buf, wwid);
> > @@ -272,8 +270,6 @@ static void test_wwid_unmangle_06(void **state)
> > =C2=A0=09const char *const expected =3D "wwid with\\mangled
> > backslash";
> > =C2=A0=09size_t res;
> > =C2=A0
> > -=09skip();
> > -
> > =C2=A0=09will_return_int(__wrap_check_wwids_file, 1);
> > =C2=A0=09will_return_int(__wrap_check_wwids_file, 1);
> > =C2=A0=09res =3D maybe_unmangle_wwid(wwid_buf, wwid);
> > @@ -767,7 +763,7 @@ static void test_mangle_hex_01(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\x3bY", "X;Y" },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* \xHH sequences encoding a UTF-8 character */
> > @@ -781,7 +777,7 @@ static void test_mangle_hex_02(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\xe2\\x86\\x92Y",
> > "X=E2=86=92Y" },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* \xHH sequence encoding an unprintable character */
> > @@ -795,7 +791,7 @@ static void test_mangle_hex_03(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\x09Y", "X_Y" },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* \xHH sequence that has been mangled several times */
> > @@ -809,8 +805,7 @@ static void test_mangle_hex_04(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\x5cx5cx3bY",
> > "X;Y" },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(NO_MANGLE) | SKIP(SG_INQ_MANGLE)
> > |
> > -=09=09=09=09=C2=A0=C2=A0=C2=A0 SKIP(SCSI_ID_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* illegal ASCII and UTF-8 characters */
> > @@ -838,7 +833,7 @@ static void test_mangle_combo_02(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X_Y\\x3bZ", "X_Y;Z"
> > },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* illegal ASCII character after \xHH sequence */
> > @@ -852,7 +847,7 @@ static void test_mangle_combo_03(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\x3bY_Z", "X;Y_Z"
> > },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* UTF-8 character before \xHH sequence */
> > @@ -866,7 +861,7 @@ static void test_mangle_combo_04(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X=E2=86=92Y\\x3bZ", "X=E2=86=92Y=
;Z"
> > },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* UTF-8 character after \xHH sequence */
> > @@ -880,7 +875,7 @@ static void test_mangle_combo_05(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\x3bY=E2=86=92Z", "X;Y=E2=86=
=92Z"
> > },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* illegal ASCII, UTF-8 character, and \xHH sequence */
> > @@ -894,7 +889,7 @@ static void test_mangle_combo_06(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X=E2=86=92Y_Z\\x3b",
> > "X=E2=86=92Y_Z;" },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0/* \xHH sequence, UTF-8 character, and illegal ASCII */
> > @@ -908,7 +903,7 @@ static void test_mangle_combo_07(void **state)
> > =C2=A0=09=09=09[SCSI_ID_MANGLE] =3D { "X\\x3bY=E2=86=92Z_",
> > "X;Y=E2=86=92Z_" },
> > =C2=A0=09=09}
> > =C2=A0=09};
> > -=09run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> > +=09run_mangle_test(&t, 0);
> > =C2=A0}
> > =C2=A0
> > =C2=A0static int test_wwid_mangle_unmangle(void)
> > --=20
> > 2.56.1
> >=20

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
