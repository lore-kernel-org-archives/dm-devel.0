Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055434;
	b=zI0u4ll97/8k9xnEcZQSxAiCUVvFBu2bUcRrCNHM7s5q0jhlHfovT4Donj9nCc2emMXP
	 LHiPhZn/d0xut6PM301GKO6CnRPbXUrccGdTcTIM6YaJBnghY+8bPxvjwLmmPgmWOlM29
	 onLM96eGe0cJE17tjBIfdwJhAUw85mviH6H8zHQMosIZDejMSV/1bAVdF5wVygF0Rgsrn
	 AxpVH8/+oJqQhra3dq2XseQZCKg2qJ0UPTgjmYPugSD6ze5+BvgWEUWfywZjGSDpHozOm
	 gQyMLFEzHzhyOnpgdbMRWxbi8B+bSrlxqfUR6c+LaVEndTOWFw3wEohPNsKBmd7btgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055434;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/z/EYDk5PVn2IBk0sm1GRGLm0vtME/a/9C71l49RTK4=;
	b=KZtiwHwW8k+g2LSHQCX4N99HXFS+6P4bR0oDei1rBimX6vOHhQV+aIJBUT3QiKww4akY
	 1n+YbdfRG+lv/J7diWExR6pl4q8qzrBWb835SYLMTaEGp0hmQPptOvKiPUHrpkxKm0+52
	 MZn+/711LRJ8mphAWhRQy3TJK3Ly/0rMuXz30CIQRmaum233LjyZxJcN6/ZCSTD8whWtl
	 tpuVdeymoJgVN+ZHRqtYl2O3wYhVmtZTFrM29zQLcPuCVCZB1AAhCNp6Z5b3BMAzoGjP4
	 hgAh2OP2fJTbXD7L7bCSTKwDnYBiB3hG7ECwVFNQc/313sPoQtp7XglyL2kqSrHZiXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="S4Q/vh30";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.6
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazolkn19010006.outbound.protection.outlook.com [52.103.2.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94AC606A332
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94AC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=S4Q/vh30
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vX6dv/BnQ6rFO1LW4YI2uL2c3+2H9iBF6kX9Q50p/LAZvJ8nQxMNhlLnAo8hNsymBDlqp82QMY3Z7aQMp18V1wz9QunWs9NUs7uLbgRLusSyVGPcHZwuEYNeChWp2S5Qr/koxIG0BzzKdRUdtr1mpfC3VUh1U/Fb/k6Y7DQ7EtuyP79aOoR9I3yG9Xh5f66nUeYGX4AetRD6+cI4L4zJGkk1nERhx9bFpoT3SQn9O3U49g2NmQnJKE3uoTOmZwVP5T4m1lCWclTMIaunEPMXpJoSk20jfaEqc0iMJWrMgn/tbZuSGFacaqKtZHLNkRyhcYQ06KNpwK1PyDjRPaEmLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=/z/EYDk5PVn2IBk0sm1GRGLm0vtME/a/9C71l49RTK4=;
 b=AwCP0Bi7Mj1wcU2xXIqIx6pLM9uPigo2ofnj7PdjMD1PZbVZIXuWQCMamG2rF4yKvyjguWI+oaC6Msd8gFbmLrzNHyRWFcbXBXWFoqcjX+AqVlmhBa+H0QwR0mt+hXzahyXeIyj2sX7NBMVw/s1WICw8lkpzMS+n6QbMH14D0NdKrUpydfEfvwBBPhNMFcDAFhDoD3AuLwxPG4KarK0KzeeoxtmB8SqSSrNGDpb7Bcdtzm6UcoTVbrWRkd1hS9ZmtMQouYI+sWt1svnDAwaLWF2sof7Hgtca5esZGBssXQ7JoMQMVy0816AI+S4r3fcOcelkZ0o1yT/z9abEQT+KvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/z/EYDk5PVn2IBk0sm1GRGLm0vtME/a/9C71l49RTK4=;
 b=S4Q/vh30290yGKXzHWMXhPeD5qKBUnLIHbRRWnznrdjq16xbskJQf2nKfC83GMhA4yEZjB5SpVScHTgpoKcJ2WHallEBFcHGx1LmT6Zwq1bQdlgWU+BHz5FusdD4liMHgEPIr+puNMGgHQvmbJKJggCKYV5/VZ9KmipC9/gX1zzu0WfroiXF+9kO/B4wF5OmqVko/Q7BxjlssQOOAppt1C152ue6dKjnDHlQEspcTePHd+5iZDsg20Hx2agv+2NzKZwTa6LFZJpAJwdCUYSPhRFTlu0GqFs4HdvMupOEP/mjaKSs3y/ZCX/g+mEyseXWjxL5JPneMhMqC6vcEkue2Q==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by PH0PR05MB8092.namprd05.prod.outlook.com (2603:10b6:510:97::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:17:08 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:17:08 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>, Benjamin Marzinski
	<bmarzins@redhat.com>
CC: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>, Dan Carpenter
	<error27@gmail.com>, Yingjie Wang <x-professor@outlook.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH 2/3] dm zoned: check the metadata zones before recovering a
 metadata set
Thread-Topic: [PATCH 2/3] dm zoned: check the metadata zones before recovering
 a metadata set
Thread-Index: AQHdgOY//8Gzs/C9QkyB1LWx+AMK4Q==
Date: Mon, 30 Nov 2026 16:17:08 +0000
Message-ID: <20261130161707.3536733-1-x-professor@outlook.com>
References: <20261130161425.3535695-1-x-professor@outlook.com>
In-Reply-To: <20261130161425.3535695-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|PH0PR05MB8092:EE_
x-ms-office365-filtering-correlation-id: 1f0ad6e3-10ab-468e-fb14-08df4efd61a0
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|31061999003|25010399006|24121999003|41001999006|4140399003|15080799012|12121999013|19110799012|8060799015|8062599012|38102599003|51005399006|24021099003|3412199025|440099028|102099032|40105399003|26121999007|1710799026;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?56z9/knVAPZ5e6CuzaO4KMR21bgiAUXDRvwKndXipIJvZGVITuJj28nkwT?=
 =?iso-8859-1?Q?V3jijnUKvanZtisurzvkQBqez/Xvs8v/xu0oeaxrz1MyM9KCWyeaeLFfj5?=
 =?iso-8859-1?Q?tOy3VVFsJ4xJxCkUiATrNhvV3CaO+Xg6QjbtHJV1+kn1VoF2kbH8m5cqo4?=
 =?iso-8859-1?Q?d6ms7Usk4eTCNVtEh+bIwIU1eht6aDBa87orc1vw6AMgDdlk0hI9Rrchee?=
 =?iso-8859-1?Q?TP9zfdike4fJWLnr5a5TCOEE8PF8+UYtctMiqY05xo6YrU/7hUjdcT6EUa?=
 =?iso-8859-1?Q?7imWhhdbUV1oD065SDUkunDkj9MQjpKhyQfX5WxC++UgEnyphGkUJBRwYp?=
 =?iso-8859-1?Q?Tlz5kxYdPJU2hhKBlD/40NtV9x/n4+BMj1xURmGmtMy5wtjFGCTAQki4JZ?=
 =?iso-8859-1?Q?PxmcbQaN372x5Yq221qqDRfqzxsHVk55bkbeE2zwtRt6obWSEvuD33CJE6?=
 =?iso-8859-1?Q?byCn5C7Y0e8Qei4pU2hE7LPS9WaNgtI+ngZkPtyQTHqkS6ARjc7/RubQl/?=
 =?iso-8859-1?Q?oyUCrIem1QQ8CVHotBp0RRVTIrs57kRyRA+PdvGoTGh8S/NVHUDxQ3KX8f?=
 =?iso-8859-1?Q?Qd1MpQ1wTMoO6YdwDIgrWcuSo5cv5jZYHJb1z/NtdE+vjYEIf8gm1YU5Kz?=
 =?iso-8859-1?Q?U1QrT3a3bjA/dYQOE+MGag06mKWA+VAH21o3lmM+VsliwhngwXobTSsJnY?=
 =?iso-8859-1?Q?UVEt60CCG1uqJ1B5df5s2FDgHYuLXQoYAlA3QYokwuO5MLsC5/9PNMrlOM?=
 =?iso-8859-1?Q?/2ZmNA9RDxI2NU8Xn5nTBJkOxUvBvYopxT1ayksPMVanRmlIiznFfO5pyi?=
 =?iso-8859-1?Q?edBT0ZhaDkp6qQ087mwbQn1vVjLbKu5rI+Z6c/4tQap0ksFepfcap+YtT0?=
 =?iso-8859-1?Q?/fjxLK1AJL5Q1VjXGLWPr1YPUvbHzrHKwYcIVo+5U7B/bvGXF/3EekllL5?=
 =?iso-8859-1?Q?8PeTJ2yDObLihdkh/CSCbnmObQDQGL6lxE9iDfgbUqhnf7iGSyx+Ifnldn?=
 =?iso-8859-1?Q?OFGpNN4XBjzQsxpS94HCXcbuOYbU1V5i6pzDB6MsE20Ow64u0iD6THNYSI?=
 =?iso-8859-1?Q?fquZW9AeK88NuQ5xTllaaFi61pxvK05GUVmzw3d79d5QsUJ+bypBXv6SsS?=
 =?iso-8859-1?Q?b9tCfrxpAbenHRyey4pNv7LaG/wjRhjCxROsuX+bX60CwdXkUghmYDcpKH?=
 =?iso-8859-1?Q?WpT2nOwTBKrfDg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?14vW5ofgYrhBpseQhKrGslCWtuhJnzFEeroA2wYcENovhTWuIINLZE4yXL?=
 =?iso-8859-1?Q?CPnOJI9zjdyeDcxz9JykAlFuDoZREzqBxbBHNpMPfBXMy2mKfroTqCLO68?=
 =?iso-8859-1?Q?9lSsvB58LiUspHLKBQAppNs7I9a/9yen0MnwG0U0f2Vp0fvdBjvniyrCSy?=
 =?iso-8859-1?Q?aDI7/VMXFLAd5nA6iEZCqV77FEFJxzXGM3tqiGXQ9ULbhLpdfT28fLopTf?=
 =?iso-8859-1?Q?Io7Gwo5PhoV+gJB+n3xQdhSX68eBABBpaWjyqeQPhf1u2JJ0Fw4tL7u3D0?=
 =?iso-8859-1?Q?av60F61iyxSuKm8RInsHjYaxP+8Ty83M6SIV3mxBtIOt2c07wb1gqNEirZ?=
 =?iso-8859-1?Q?SggJpvRM8SfoOSuqVArn50GKMvR/XHA9ALKeF0CWr4ZAQ9DRO5tC2Fb0LY?=
 =?iso-8859-1?Q?Iz5H8zA/KgIhhVOfweA18DimjkFk5fCyWNXVV3lpLporgXiwfMhPjSGcXC?=
 =?iso-8859-1?Q?2qEpRsMYGhRBXnI6j1SHtR3bugB86fCB5iEc8+VQFR9pg1DJD3ikaWuxn4?=
 =?iso-8859-1?Q?lwxLrgROkApMm9FWoW9FFu/00iYh5ip5gooLClfEksKHJCeZwhYFRRaXA0?=
 =?iso-8859-1?Q?acDavfIUI9Eyhc54EiZb26uiRg9tytSlC+gdSZnCTwMYAccSzeBtefkwE4?=
 =?iso-8859-1?Q?/CDd97io++TqsD8+HUJ+r2PBqmIFc7ljzIpCaner3KDb7pKNx8Il/xpekk?=
 =?iso-8859-1?Q?cWyamZlhsmHJTj4tyBnEKcAMKosMpOUjhdKnYW+J6unAI6DXxd+7gsnSkM?=
 =?iso-8859-1?Q?Ie7DH5cHfLmBROkuBvEX61bxECRTCD3arLpYlpsstZZ7GD1c3+qrmZpg+f?=
 =?iso-8859-1?Q?GvBUc1hEp1QSbiybFXZb84OXccagljmLSJYyvWSnpGmrHNFUS9dOblxlUt?=
 =?iso-8859-1?Q?pd7UQcouZ/1YBtLAssA8G1VjessXYmQQl4q9OhSSgt1Q04L3bs33S0QkK5?=
 =?iso-8859-1?Q?PMe9P5XhwC+vswuvNvZRI6v4w6SOLXI9S3xa81MrTmhdWfw3ClHxqoU683?=
 =?iso-8859-1?Q?rEkdB1bdsYaXObeUHDtiC/MXyaIpDKiZpKuOH6YWWzs+SowYjuIAtZ9dSW?=
 =?iso-8859-1?Q?Mvd4UoTbu5FB+UH4Gf7S/Icqnjkive6FaCf96D/Rw+rrVveDGY/Tvj0Fwu?=
 =?iso-8859-1?Q?0u/8svbHHkTYsdn84KbkhUGQgsraYsoQbrrSuEkm2oGVxhI5/8pMzgEWMS?=
 =?iso-8859-1?Q?NknrVWYUfavSSvfTmJVL9cDvTvYkaAYnXJdIYk2CVq8Jco+yA9W64IclrJ?=
 =?iso-8859-1?Q?gOI3ORcV6c5s0uoRUWOoNtIGpcZDpq67KiuQT6l0trW//tSANSimoXMgBF?=
 =?iso-8859-1?Q?YDFfHXmhUlT/FIPxRLdOJTSzKbRexOB8UqXSTj1neFLmmJ2fx8ckNXyei8?=
 =?iso-8859-1?Q?ErsWa6v1Rp2sZMVvmozSy9rg0uAI88m2Bf4x8yJFI3exa6v0XfUm6yZnHq?=
 =?iso-8859-1?Q?RBDjaZRVBaSdYPdZ?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f0ad6e3-10ab-468e-fb14-08df4efd61a0
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:17:08.1437
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB8092

dmz_ctr_metadata() verifies that the zones of both metadata sets exist=0A=
and are random or cache zones, but only after dmz_load_sb() has=0A=
returned.  By then, dmz_recover_mblocks() may already have written to=0A=
these zones.=0A=
=0A=
The position of the secondary superblock is not checked against the=0A=
number of metadata zones it describes either.  If=0A=
dmz_lookup_secondary_sb() finds it in the first zone searched and it=0A=
describes two metadata zones per set, for example, recovering the=0A=
primary set overwrites the secondary superblock that it is recovering=0A=
from, and the table is loaded.=0A=
=0A=
Move the zone checks to dmz_check_sb(), and also check there that the=0A=
zones are on the device that holds the metadata and that the secondary=0A=
superblock is where it is expected to be.  Volumes formatted with dmzadm=0A=
are not affected, because it places the secondary set right after the=0A=
primary one and requires both to fit on that device.=0A=
=0A=
This is needed before fixing dmz_lookup_secondary_sb().  Otherwise, more=0A=
superblocks would be found and used for recovery without these checks.=0A=
=0A=
Fixes: 3b1a94c88b79 ("dm zoned: drive-managed zoned block device target")=
=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 drivers/md/dm-zoned-metadata.c | 35 +++++++++++++++++++++-------------=0A=
 1 file changed, 22 insertions(+), 13 deletions(-)=0A=
=0A=
diff --git a/drivers/md/dm-zoned-metadata.c b/drivers/md/dm-zoned-metadata.=
c=0A=
index 1168537bb70d..91cc8d28e524 100644=0A=
--- a/drivers/md/dm-zoned-metadata.c=0A=
+++ b/drivers/md/dm-zoned-metadata.c=0A=
@@ -974,7 +974,7 @@ static int dmz_check_sb(struct dmz_metadata *zmd, struc=
t dmz_sb *dsb,=0A=
 {=0A=
 	struct dmz_super *sb =3D dsb->sb;=0A=
 	struct dmz_dev *dev =3D dsb->dev;=0A=
-	unsigned int nr_meta_zones, nr_data_zones;=0A=
+	unsigned int nr_meta_zones, nr_data_zones, i;=0A=
 	u32 crc, stored_crc;=0A=
 	u64 gen, sb_block;=0A=
 =0A=
@@ -1059,6 +1059,27 @@ static int dmz_check_sb(struct dmz_metadata *zmd, st=
ruct dmz_sb *dsb,=0A=
 		return -ENXIO;=0A=
 	}=0A=
 =0A=
+	/* The secondary set immediately follows the primary set */=0A=
+	if (dsb =3D=3D &zmd->sb[1] &&=0A=
+	    dsb->zone->id !=3D zmd->sb[0].zone->id + nr_meta_zones) {=0A=
+		dmz_dev_err(dev, "Invalid secondary superblock zone %u",=0A=
+			    dsb->zone->id);=0A=
+		return -ENXIO;=0A=
+	}=0A=
+=0A=
+	for (i =3D 0; i < nr_meta_zones << 1; i++) {=0A=
+		struct dm_zone *zone =3D dmz_get(zmd, zmd->sb[0].zone->id + i);=0A=
+=0A=
+		if (!zone || zone->dev !=3D dev) {=0A=
+			dmz_dev_err(dev, "metadata zone %u not present", i);=0A=
+			return -ENXIO;=0A=
+		}=0A=
+		if (!dmz_is_rnd(zone) && !dmz_is_cache(zone)) {=0A=
+			dmz_dev_err(dev, "metadata zone %u is not random", i);=0A=
+			return -ENXIO;=0A=
+		}=0A=
+	}=0A=
+=0A=
 	if (!le32_to_cpu(sb->nr_reserved_seq) ||=0A=
 	    le32_to_cpu(sb->nr_reserved_seq) >=3D (zmd->nr_useable_zones - nr_met=
a_zones)) {=0A=
 		dmz_dev_err(dev, "Invalid number of reserved sequential zones");=0A=
@@ -2900,18 +2921,6 @@ int dmz_ctr_metadata(struct dmz_dev *dev, int num_de=
v,=0A=
 	/* Set metadata zones starting from sb_zone */=0A=
 	for (i =3D 0; i < zmd->nr_meta_zones << 1; i++) {=0A=
 		zone =3D dmz_get(zmd, zmd->sb[0].zone->id + i);=0A=
-		if (!zone) {=0A=
-			dmz_zmd_err(zmd,=0A=
-				    "metadata zone %u not present", i);=0A=
-			ret =3D -ENXIO;=0A=
-			goto err;=0A=
-		}=0A=
-		if (!dmz_is_rnd(zone) && !dmz_is_cache(zone)) {=0A=
-			dmz_zmd_err(zmd,=0A=
-				    "metadata zone %d is not random", i);=0A=
-			ret =3D -ENXIO;=0A=
-			goto err;=0A=
-		}=0A=
 		set_bit(DMZ_META, &zone->flags);=0A=
 	}=0A=
 	/* Load mapping table */=0A=
