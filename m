Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738571;
	b=uwudkzNu18yViMUn0SBCHo2TGYBWVbcQgNc7ATDGD8GILaIvaf2w/lR5VqW6OcbBkVYW
	 PbDe0Qb2M+5ED6DQw3Tot5ix/hiGBETu3CvnaKyfXHdLcmGa2nxPxgyh+nKUXVQjPDcyp
	 rJNd1MJddHyPoYUqlst0cWUCMyuTpDYvTskuqa8ox7thRQiJZSugbAs7uFdGUIwD8xOfS
	 mnVhf6hPFe29BJJLd7z3zB77oU1XITx4DlBbDUoZgCMth8+N2GU0BO9NfIBU7j33TcO/3
	 XQpBrH2c4WOG5ANRW87eykGJC0+6Gj0pWyy6Z0ZtVCmrygLA3OJmSCrsgr7QtRZmvZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738571;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=LDdkKLPnsAGxT2hBdRNFEELDlVp9z9YRQ7c95KGh8As=;
	b=LG5z1VdITHjspRDTlVquUK9cCvBZFZQukjkFGq2w4guj6TVdWVjg6u1Q6asxa0dd4Mr6
	 5anc88QTrUEYQr90InyK2Hb/oI5AA0lgOKiu0XQVTG17Lhfo396OR0WfQtHh2qoIJFsjt
	 LXF12AUtA5TfU7AdCkHvMB0Yj53AwrZxTuFTvyvTCWMGVfHLxajF8cGPPPBNyJ15NHnZk
	 YeMchzTyQKBRhkNGZJ5gUpNzmk/UoJXBlUJqKdwcI7ES3/u8vDNMMxgXbWXAx16eCihum
	 AMJQlA03RxD3c10My9NItpjvj2zS65SBJ3YbByoCo8Uy4N62FV+5qqZxSUFCoiCK22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=g7OVIpxO;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=g7OVIpxO;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA4F606A32D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 14:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=g7OVIpxO;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=g7OVIpxO
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 31D4E226D5;
	Tue,  8 Dec 2026 14:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796738563; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LDdkKLPnsAGxT2hBdRNFEELDlVp9z9YRQ7c95KGh8As=;
	b=g7OVIpxOBa+XfJvUGYiln24I5cRoVkWD20YQ9O+cIDvasZof3Sg291Wn7KCeyyTDwACHDb
	4n9VZQvCF+qoHMcXn1h8/BMCYON4rsg/GOpmWP5iFvHMHWS5zPd1SZ7B5jv3MGVcRQYPYI
	I4t3gSvjhvD8SScwB7NePOl4yltLPyA=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796738563; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LDdkKLPnsAGxT2hBdRNFEELDlVp9z9YRQ7c95KGh8As=;
	b=g7OVIpxOBa+XfJvUGYiln24I5cRoVkWD20YQ9O+cIDvasZof3Sg291Wn7KCeyyTDwACHDb
	4n9VZQvCF+qoHMcXn1h8/BMCYON4rsg/GOpmWP5iFvHMHWS5zPd1SZ7B5jv3MGVcRQYPYI
	I4t3gSvjhvD8SScwB7NePOl4yltLPyA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5965134C6;
	Tue,  8 Dec 2026 14:02:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id MfWmLgIOGGuiCAAAD6G6ig
	(envelope-from <mwilck@suse.com>); Tue, 08 Dec 2026 14:02:42 +0000
Message-ID: <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>, mwilck@suse.de
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Tue, 08 Dec 2026 15:02:42 +0100
In-Reply-To: <axdY6M7MldfU5qkB@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
	 <20261006204530.993731-3-mwilck@suse.de> <axdY6M7MldfU5qkB@redhat.com>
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
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
X-Spam-Score: -13.30
X-Spam-Level: 
X-Spam-Flag: NO

On Mon, 2026-12-07 at 20:10 -0500, Benjamin Marzinski wrote:
> On Tue, Oct 06, 2026 at 10:45:22PM +0200, mwilck@suse.de=C2=A0wrote:
> > From: Martin Wilck <mwilck@suse.com>
> >=20
> >=20
> > +=09=09if (*src =3D=3D '\\') {
> > +=09=09=09char hex[3], c;
> > +
> > +=09=09=09/*
> > +=09=09=09 * udev mangling always outputs 2-digit
> > hex numbers
> > +=09=09=09 * 1-digit would be unprintable, anyway
> > +=09=09=09 */
> > +=09=09=09if (src + 4 > wwid + len || *(src + 1) !=3D
> > 'x' ||
> > +=09=09=09=C2=A0=C2=A0=C2=A0 sscanf(src + 2, "%2[A-Fa-f0-9]", hex)
> > =3D=3D 0 ||
> > +=09=09=09=C2=A0=C2=A0=C2=A0 strlen(hex) !=3D 2) {
> > +=09=09=09=09condlog(3, "%s: wwid \"%s\"
> > contains invalid mangle sequence \"%s\"",
> > +=09=09=09=09=09__func__, wwid, src);
> > +=09=09=09=09invalid =3D true;
> > +=09=09=09=09break;
> > +=09=09=09}
> > +=09=09=09mangled =3D true;
> > +=09=09=09src +=3D 1 + strlen(hex);
>=20
> Nitpick: we know setlen(hex) is 2 here, so we can just use "src +=3D 3"
> with a comment explaining that this makes the next loop check the
> character after "\xHH"
>=20

ok.

> > +=09=09=09c =3D strtol(hex, NULL, 16);
> > +=09=09=09/* Allow non-ascii unicode, but avoid non-
> > printable characters */
> > +=09=09=09*dst =3D (c & 0x80) || isprint(c) ? c : '_';
> > +=09=09} else {
> > +=09=09=09condlog(3, "%s: wwid \"%s\" contains
> > illegal character '%02x'",
> > +=09=09=09=09__func__, wwid, (unsigned
> > char)*src);
>=20
> Red Hat uses scsi_id, which has a small issue here. It has always
> mangled invalid characters to '_', but it doesn't mangle multibyte
> utf-8
> characters. This function works with it, but it will trigger a
> warning
> whenever a scsi_id returned wwid has an un-escaped multi-byte utf-8
> character.
>=20
> To make it accept wwids from either sg_inq or scsi_id, we could just
> except (c & 0x80) characters in _is_whitelisted_char(), (trusting
> scsi_id to validate the utf-8 characters). Alternatively we could
> still
> set "invalid =3D true" here, but only print the illegal character
> message
> if !(c & 0x80). But that would produce the odd effect that a scsi_id
> returned wwid that contains a real \xHH sequence would get it
> unmangled
> by multipath if it came before any multi-byte utf-8 characters, but
> not
> after.

To the best of my knowledge, the two cases will both not be unmangled.
I will add a test case in tests/wwid_unmangle.c to demonstrate it.
And I will change the code not to print a warning at level 3 if a=20
character with bit 7 set is encountered.

Let me know if I am overlooking something.

> > +=09=09=09invalid =3D true;
> > +=09=09=09break;
> > +=09=09}
> > +=09}
> > +
> > +=09/*
> > +=09 * 1. If we found an invalid character, it can't be
> > mangled by udev,
> > +=09 *=C2=A0=C2=A0=C2=A0 use original WWID.
> > +=09 * 2. If we didn't found a `\xHH`, it isn't mangled, use
> > original.
> > +=09 * 3. If the unmangled WWID is known, use it.
> > +=09 * 4. If the original WWID is known, use it.
> > +=09 * 5. If in doubt, use the unmangled WWID.
> > +=09 */
> > +=09if (invalid || !mangled ||
> > +=09=C2=A0=C2=A0=C2=A0 (check_wwids_file(buf, 0) && !check_wwids_file(w=
wid,
> > 0))) {
> > +=09=09rc =3D strlcpy(new_wwid, wwid, WWID_SIZE);
> > +=09=09condlog(4, "%s: kept WWID \"%s\"", __func__,
> > new_wwid);
> > +=09} else {
> > +=09=09*dst =3D '\0';
>=20
> Don't we need to NULL terminate buf before we pass it to
> check_wwids_file()?

Right, thanks.

Martin


--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
